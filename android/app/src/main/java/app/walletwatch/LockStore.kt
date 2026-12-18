package app.walletwatch

import android.annotation.SuppressLint
import android.content.Context
import android.content.SharedPreferences
import android.os.SystemClock
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyPermanentlyInvalidatedException
import android.security.keystore.KeyProperties
import android.util.Base64
import androidx.core.content.edit
import java.security.KeyFactory
import java.security.KeyPairGenerator
import java.security.KeyStore
import java.security.MessageDigest
import java.security.PrivateKey
import java.security.SecureRandom
import java.security.spec.MGF1ParameterSpec
import java.security.spec.X509EncodedKeySpec
import javax.crypto.AEADBadTagException
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.Mac
import javax.crypto.SecretKey
import javax.crypto.SecretKeyFactory
import javax.crypto.spec.GCMParameterSpec
import javax.crypto.spec.OAEPParameterSpec
import javax.crypto.spec.PBEKeySpec
import javax.crypto.spec.PSource
import javax.crypto.spec.SecretKeySpec

/**
 * The chosen unlock method, and the locked copies of the data key.
 *
 * The data key (a random AES-256 key that encrypts everything saved) is never stored as it is. Up to two locked
 * copies are kept:
 *  - the code copy, for a code or pattern: sealed with
 *      HMAC-SHA256(keystore key, PBKDF2-SHA256(secret, random salt, about 0.7 s of work))
 *    and sealed again with a Keystore key that only works while the phone is unlocked. The HMAC key can't leave
 *    the secure hardware, so guessing has to happen on this phone, and each guess costs the full key stretching.
 *    Without the right code the data key can't be recovered, even by someone with full (root) access.
 *  - the screen-lock copy: sealed with an RSA key whose private half the secure hardware only uses after it has
 *    checked a strong biometric or the phone's own screen lock itself, so those attempts are limited and slowed
 *    by the phone, not by this app. It unlocks fingerprint mode, and "Forgot your code?" for a code or pattern.
 *
 * After [FREE_ATTEMPTS] wrong codes each further miss means a wait: 30 s, doubling every time, up to about 32 min.
 * Waits are timed with the time since the phone started, which can't be changed in Settings like the clock can.
 * A restart resets that timer, so a wait that was running starts again in full.
 */
@SuppressLint("ApplySharedPref") // the lock state must be on disk before a result is acted on
class LockStore(context: Context) {

    private val prefs = context.getSharedPreferences("app_lock", Context.MODE_PRIVATE)

    /** "biometric", "pin", "pattern", or null when nothing has been chosen yet. */
    val method: String? get() = prefs.getString(K_METHOD, null)

    /** A code or pattern from before the data key was tied to it: only a check value is stored. */
    val legacy: Boolean get() = prefs.contains(K_HASH)

    /** Neither locked copy exists, so the data (if any) is still in the old format. */
    val noKeyYet: Boolean get() = !prefs.contains(K_CODE) && !prefs.contains(K_SCREEN)

    val hasScreenCopy: Boolean get() = prefs.contains(K_SCREEN)

    /** The key that opens the code copy, kept only while the app is unlocked, so the data key can be replaced. */
    @Volatile private var kek: ByteArray? = null

    fun forget() { kek?.fill(0); kek = null }

    /** Slow: call off the main thread. Locks [dataKey] with [secret], which becomes the unlock method. */
    fun setSecret(method: String, secret: String, dataKey: ByteArray) {
        require(method == PIN || method == PATTERN)
        val salt = ByteArray(16).also { SecureRandom().nextBytes(it) }
        val rounds = calibrate()
        val k = derive(secret, salt, rounds)
        val sealed = outerSeal(seal(k, dataKey))
        prefs.edit(commit = true) {
            putString(K_METHOD, method).putString(K_SALT, b64(salt)).putInt(K_ROUNDS, rounds).putString(K_CODE, b64(sealed))
                .remove(K_HASH).clearLockout()
        }
        forget(); kek = k
    }

    /** Fingerprint mode: only the screen-lock copy is kept. Call [ensureScreenCopy] first. */
    fun setBiometric() {
        prefs.edit(commit = true) { putString(K_METHOD, BIOMETRIC).remove(K_SALT).remove(K_ROUNDS).remove(K_CODE).remove(K_HASH).clearLockout() }
        forget()
    }

    /** One check at a time; the slow key stretching runs outside the lock that [lockoutRemainingMs] needs. */
    private val verifying = Any()

    /**
     * Slow: call off the main thread. Counts failures and starts waits.
     * Returns the data key, [LEGACY_OK] (an empty array) when an old-style code is right and the caller must make a
     * new data key, or null when the secret is wrong. Throws when the secure hardware fails, which isn't counted.
     */
    fun unlock(secret: String): ByteArray? = synchronized(verifying) {
        if (lockoutRemainingMs() > 0) return null
        val salt = prefs.getString(K_SALT, null)?.let(::unb64) ?: return null
        val oldHash = prefs.getString(K_HASH, null)
        val result: ByteArray? = if (oldHash != null) {
            val hash = unb64(oldHash)
            if (MessageDigest.isEqual(derive(secret, salt, LEGACY_ROUNDS), hash)) LEGACY_OK else null
        } else {
            val sealed = prefs.getString(K_CODE, null)?.let(::unb64) ?: return null
            val inner = outerOpen(sealed) // hardware trouble throws here, before any guess is counted
            val k = derive(secret, salt, prefs.getInt(K_ROUNDS, LEGACY_ROUNDS))
            try { open(k, inner).also { forget(); kek = k } } catch (e: AEADBadTagException) { k.fill(0); null }
        }
        synchronized(this) { record(result != null) }
        result
    }

    /** Locks a replacement data key with whatever copies exist now. Needs the app to be unlocked. */
    fun rekey(dataKey: ByteArray, screenLock: Boolean): Boolean = try {
        val code = if (method == BIOMETRIC) null else outerSeal(seal(kek ?: return false, dataKey))
        if (code != null) prefs.edit(commit = true) { putString(K_CODE, b64(code)) }
        if (screenLock) ensureScreenCopy(dataKey, force = true) else prefs.edit(commit = true) { remove(K_SCREEN) }
        true
    } catch (e: Exception) { false }

    // ---------- the screen-lock copy ----------

    /** Makes (or remakes) the screen-lock copy. No prompt is needed: sealing uses the public half only. */
    fun ensureScreenCopy(dataKey: ByteArray, force: Boolean = false): Boolean = try {
        val ks = keystore()
        val valid = ks.containsAlias(SCREEN_ALIAS) && try { decryptCipher(ks); true } catch (e: KeyPermanentlyInvalidatedException) { false }
        if (!valid) { ks.deleteEntry(SCREEN_ALIAS); createScreenKey() }
        if (force || !valid || !prefs.contains(K_SCREEN)) {
            val pub = KeyFactory.getInstance("RSA").generatePublic(X509EncodedKeySpec(ks.getCertificate(SCREEN_ALIAS).publicKey.encoded))
            val c = Cipher.getInstance(RSA_TRANSFORM).apply { init(Cipher.ENCRYPT_MODE, pub, OAEP) }
            prefs.edit(commit = true) { putString(K_SCREEN, b64(c.doFinal(dataKey))) }
        }
        true
    } catch (e: Exception) { false }

    fun dropScreenCopy() {
        prefs.edit(commit = true) { remove(K_SCREEN) }
        try { keystore().deleteEntry(SCREEN_ALIAS) } catch (_: Exception) { }
    }

    /** Set by [screenCipher] when Android erased the key, which happens when the phone's screen lock is removed. */
    var screenKeyLost = false
        private set

    /** A cipher for the system prompt; it opens the screen-lock copy once the secure hardware has checked the user. */
    fun screenCipher(): Cipher? {
        screenKeyLost = false
        if (!prefs.contains(K_SCREEN)) return null
        return try {
            decryptCipher(keystore())
        } catch (e: KeyPermanentlyInvalidatedException) {
            screenKeyLost = true; null
        } catch (e: Exception) {
            if (!keystore().containsAlias(SCREEN_ALIAS)) screenKeyLost = true
            null
        }
    }

    /** The data key, from a cipher the system prompt has authorised. */
    fun openScreenCopy(cipher: Cipher): ByteArray? = try {
        prefs.getString(K_SCREEN, null)?.let { cipher.doFinal(unb64(it)) }
    } catch (e: Exception) { null }

    /** Clears waits after the phone's own screen lock proved who the user is. */
    fun clearLockout() { prefs.edit(commit = true) { clearLockout() } }

    private fun decryptCipher(ks: KeyStore): Cipher {
        val key = ks.getKey(SCREEN_ALIAS, null) as PrivateKey
        return Cipher.getInstance(RSA_TRANSFORM).apply { init(Cipher.DECRYPT_MODE, key, OAEP) }
    }

    private fun createScreenKey() {
        KeyPairGenerator.getInstance(KeyProperties.KEY_ALGORITHM_RSA, ANDROID_KEYSTORE).run {
            initialize(
                KeyGenParameterSpec.Builder(SCREEN_ALIAS, KeyProperties.PURPOSE_DECRYPT or KeyProperties.PURPOSE_ENCRYPT)
                    .setKeySize(2048)
                    .setDigests(KeyProperties.DIGEST_SHA256)
                    .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_RSA_OAEP)
                    .setUserAuthenticationRequired(true)
                    .setUserAuthenticationParameters(0, KeyProperties.AUTH_BIOMETRIC_STRONG or KeyProperties.AUTH_DEVICE_CREDENTIAL)
                    // adding a fingerprint already needs the screen lock, so it needn't lock the user out of their data
                    .setInvalidatedByBiometricEnrollment(false)
                    .build()
            )
            generateKeyPair()
        }
    }

    // ---------- waits ----------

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

    /** Forgets the method and both copies. Only for erasing everything. */
    fun clearAll() {
        prefs.edit(commit = true) { clear() }
        forget()
        try { keystore().run { deleteEntry(SCREEN_ALIAS); deleteEntry(SLOT_ALIAS) } } catch (_: Exception) { }
    }

    private fun SharedPreferences.Editor.clearLockout() =
        putInt(K_FAILS, 0).remove(K_UNTIL).remove(K_LEN)

    // ---------- key stretching and sealing ----------

    private fun derive(secret: String, salt: ByteArray, rounds: Int): ByteArray {
        val spec = PBEKeySpec(secret.toCharArray(), salt, rounds, 256)
        val stretched = try {
            SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(spec).encoded
        } finally {
            spec.clearPassword()
        }
        return Mac.getInstance("HmacSHA256").run { init(hmacKey()); doFinal(stretched) }.also { stretched.fill(0) }
    }

    /** Enough rounds for about [TARGET_MS] on this phone, so a faster phone gets more. */
    private fun calibrate(): Int {
        val probe = 20_000
        val t = SystemClock.elapsedRealtimeNanos()
        val spec = PBEKeySpec(CharArray(6) { '0' }, ByteArray(16), probe, 256)
        SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(spec).encoded.fill(0)
        val ms = maxOf(1L, (SystemClock.elapsedRealtimeNanos() - t) / 1_000_000)
        return (probe * TARGET_MS / ms).toInt().coerceIn(MIN_ROUNDS, MAX_ROUNDS)
    }

    private fun seal(k: ByteArray, plain: ByteArray): ByteArray {
        val c = Cipher.getInstance(AES_TRANSFORM).apply { init(Cipher.ENCRYPT_MODE, SecretKeySpec(k, "AES")) }
        return c.iv + c.doFinal(plain)
    }

    private fun open(k: ByteArray, sealed: ByteArray): ByteArray =
        Cipher.getInstance(AES_TRANSFORM).apply { init(Cipher.DECRYPT_MODE, SecretKeySpec(k, "AES"), GCMParameterSpec(128, sealed, 0, 12)) }
            .doFinal(sealed, 12, sealed.size - 12)

    private fun outerSeal(plain: ByteArray): ByteArray {
        val c = Cipher.getInstance(AES_TRANSFORM).apply { init(Cipher.ENCRYPT_MODE, slotKey()) }
        return c.iv + c.doFinal(plain)
    }

    private fun outerOpen(sealed: ByteArray): ByteArray =
        Cipher.getInstance(AES_TRANSFORM).apply { init(Cipher.DECRYPT_MODE, slotKey(), GCMParameterSpec(128, sealed, 0, 12)) }
            .doFinal(sealed, 12, sealed.size - 12)

    private fun keystore() = KeyStore.getInstance(ANDROID_KEYSTORE).apply { load(null) }

    private fun slotKey(): SecretKey {
        (keystore().getEntry(SLOT_ALIAS, null) as? KeyStore.SecretKeyEntry)?.let { return it.secretKey }
        val gen = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, ANDROID_KEYSTORE)
        gen.init(
            KeyGenParameterSpec.Builder(SLOT_ALIAS, KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT)
                .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                .setKeySize(256)
                .setUnlockedDeviceRequired(true)
                .build()
        )
        return gen.generateKey()
    }

    private fun hmacKey(): SecretKey {
        (keystore().getEntry(HMAC_ALIAS, null) as? KeyStore.SecretKeyEntry)?.let { return it.secretKey }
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
        /** Shortest code, or fewest pattern dots, for a new code or pattern. */
        const val MIN_LEN = 6
        /** Shortest accepted at unlock while an older, shorter code or pattern is still in use. */
        const val LEGACY_MIN_LEN = 4
        val LEGACY_OK = ByteArray(0)
        private const val LEGACY_ROUNDS = 60_000
        private const val TARGET_MS = 700L
        private const val MIN_ROUNDS = 200_000
        private const val MAX_ROUNDS = 5_000_000
        private const val ANDROID_KEYSTORE = "AndroidKeyStore"
        private const val HMAC_ALIAS = "app_lock_hmac_key"
        private const val SLOT_ALIAS = "code_copy_key"
        private const val SCREEN_ALIAS = "screen_copy_key"
        private const val AES_TRANSFORM = "AES/GCM/NoPadding"
        private const val RSA_TRANSFORM = "RSA/ECB/OAEPWithSHA-256AndMGF1Padding"
        private val OAEP = OAEPParameterSpec("SHA-256", "MGF1", MGF1ParameterSpec.SHA1, PSource.PSpecified.DEFAULT)
        private const val K_METHOD = "method"
        private const val K_SALT = "salt"
        private const val K_ROUNDS = "rounds"
        private const val K_HASH = "hash"
        private const val K_CODE = "code_copy"
        private const val K_SCREEN = "screen_copy"
        private const val K_FAILS = "fails"
        private const val K_UNTIL = "until"
        private const val K_LEN = "len"
    }
}
