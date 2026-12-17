package app.walletwatch

import android.annotation.SuppressLint
import android.content.Context
import android.content.SharedPreferences
import android.os.SystemClock
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import androidx.core.content.edit
import java.security.KeyStore
import java.security.MessageDigest
import java.security.SecureRandom
import javax.crypto.KeyGenerator
import javax.crypto.Mac
import javax.crypto.SecretKey
import javax.crypto.SecretKeyFactory
import javax.crypto.spec.PBEKeySpec

/**
 * The chosen unlock method, and the app's own code or pattern.
 *
 * A code or pattern is never stored. What is stored is
 *   HMAC-SHA256(keystore key, PBKDF2-SHA256(secret, random salt))
 * The HMAC key lives in the Android Keystore and cannot be exported, so a copy of this
 * file can't be brute-forced away from this phone. After [FREE_ATTEMPTS] wrong attempts each
 * further miss means a wait: 30 s, doubling every time, up to about 32 min.
 *
 * Waits are timed with the time since the phone started, which can't be changed in Settings like the
 * clock can. A restart resets that timer, so a wait that was running starts again in full.
 */
@SuppressLint("ApplySharedPref") // the lock state must be on disk before a result is acted on
class LockStore(context: Context) {

    private val prefs = context.getSharedPreferences("app_lock", Context.MODE_PRIVATE)

    /** "biometric", "pin", "pattern", or null when nothing has been chosen yet. */
    val method: String? get() = prefs.getString(K_METHOD, null)

    fun setBiometric() {
        prefs.edit(commit = true) { putString(K_METHOD, BIOMETRIC).remove(K_SALT).remove(K_HASH).clearLockout() }
    }

    /** Slow (PBKDF2): call off the main thread. */
    fun setSecret(method: String, secret: String) {
        require(method == PIN || method == PATTERN)
        val salt = ByteArray(16).also { SecureRandom().nextBytes(it) }
        val hash = derive(secret, salt)
        prefs.edit(commit = true) {
            putString(K_METHOD, method).putString(K_SALT, b64(salt)).putString(K_HASH, b64(hash)).clearLockout()
        }
    }

    /** One check at a time; the slow key stretching runs outside the lock that [lockoutRemainingMs] needs. */
    private val verifying = Any()

    /** Slow (PBKDF2): call off the main thread. Counts failures and starts waits. */
    fun verify(secret: String): Boolean = synchronized(verifying) {
        if (lockoutRemainingMs() > 0) return false
        val salt = prefs.getString(K_SALT, null)?.let(::unb64) ?: return false
        val hash = prefs.getString(K_HASH, null)?.let(::unb64) ?: return false
        val ok = MessageDigest.isEqual(derive(secret, salt), hash)
        synchronized(this) { record(ok) }
        ok
    }

    private fun record(ok: Boolean) {
        if (ok) {
            prefs.edit(commit = true) { clearLockout() }
        } else {
            val fails = prefs.getInt(K_FAILS, 0) + 1
            prefs.edit(commit = true) {
                putInt(K_FAILS, fails)
                if (fails >= FREE_ATTEMPTS) {
                    val len = 30_000L shl minOf(fails - FREE_ATTEMPTS, 6)
                    putLong(K_LEN, len).putLong(K_UNTIL, SystemClock.elapsedRealtime() + len)
                }
            }
        }
    }

    @Synchronized
    fun lockoutRemainingMs(): Long {
        val until = prefs.getLong(K_UNTIL, 0)
        if (until == 0L) return 0
        val now = SystemClock.elapsedRealtime()
        val len = prefs.getLong(K_LEN, 0)
        val left = until - now
        if (left > len) { // more than a full wait left: the phone restarted since it began
            prefs.edit(commit = true) { putLong(K_UNTIL, now + len) }
            return len
        }
        if (left <= 0) prefs.edit { putLong(K_UNTIL, 0) }
        return maxOf(0L, left)
    }

    /** Attempts left before the next wait starts (0 once waits have begun). */
    fun attemptsLeft(): Int = maxOf(0, FREE_ATTEMPTS - prefs.getInt(K_FAILS, 0))

    fun clearAll() { prefs.edit(commit = true) { clear() } }

    private fun SharedPreferences.Editor.clearLockout() =
        putInt(K_FAILS, 0).remove(K_UNTIL).remove(K_LEN)

    private fun derive(secret: String, salt: ByteArray): ByteArray {
        val spec = PBEKeySpec(secret.toCharArray(), salt, ITERATIONS, 256)
        val stretched = try {
            SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(spec).encoded
        } finally {
            spec.clearPassword()
        }
        return Mac.getInstance("HmacSHA256").run { init(hmacKey()); doFinal(stretched) }
    }

    private fun hmacKey(): SecretKey {
        val ks = KeyStore.getInstance(ANDROID_KEYSTORE).apply { load(null) }
        (ks.getEntry(HMAC_ALIAS, null) as? KeyStore.SecretKeyEntry)?.let { return it.secretKey }
        val gen = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_HMAC_SHA256, ANDROID_KEYSTORE)
        gen.init(KeyGenParameterSpec.Builder(HMAC_ALIAS, KeyProperties.PURPOSE_SIGN).build())
        return gen.generateKey()
    }

    private fun b64(b: ByteArray) = Base64.encodeToString(b, Base64.NO_WRAP)
    private fun unb64(s: String) = Base64.decode(s, Base64.NO_WRAP)

    companion object {
        const val BIOMETRIC = "biometric"
        const val PIN = "pin"
        const val PATTERN = "pattern"
        const val FREE_ATTEMPTS = 5
        private const val ITERATIONS = 60_000
        private const val ANDROID_KEYSTORE = "AndroidKeyStore"
        private const val HMAC_ALIAS = "app_lock_hmac_key"
        private const val K_METHOD = "method"
        private const val K_SALT = "salt"
        private const val K_HASH = "hash"
        private const val K_FAILS = "fails"
        private const val K_UNTIL = "until"
        private const val K_LEN = "len"
    }
}
