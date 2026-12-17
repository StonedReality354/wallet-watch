package app.walletwatch

import android.content.Context
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.AtomicFile
import android.webkit.JavascriptInterface
import java.io.File
import java.io.RandomAccessFile
import java.security.SecureRandom
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec

/**
 * Encrypted storage for the dashboard, exposed to the page as window.SecureStore.
 *
 * Data is encrypted with AES-256-GCM using a key that lives in the Android Keystore
 * (hardware-backed on most phones). The key never leaves the secure hardware and can only
 * be used while the phone is unlocked. The ciphertext sits in the app's private files
 * folder, which is excluded from backups.
 *
 * The page can only use it while the app is unlocked ([isUnlocked]); the app itself can always
 * erase everything with [wipeNow].
 */
class SecureStore(context: Context, private val isUnlocked: () -> Boolean) {

    private val dataFile = AtomicFile(File(context.filesDir, "data.bin"))
    private val settingsFile = AtomicFile(File(context.filesDir, "settings.bin"))

    private fun key(): SecretKey {
        val ks = KeyStore.getInstance(ANDROID_KEYSTORE).apply { load(null) }
        (ks.getEntry(ALIAS, null) as? KeyStore.SecretKeyEntry)?.let { return it.secretKey }
        val gen = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, ANDROID_KEYSTORE)
        gen.init(
            KeyGenParameterSpec.Builder(ALIAS, KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT)
                .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                .setKeySize(256)
                .setUnlockedDeviceRequired(true)
                .build()
        )
        return gen.generateKey()
    }

    private fun write(file: AtomicFile, text: String): Boolean = try {
        val cipher = Cipher.getInstance(TRANSFORM).apply { init(Cipher.ENCRYPT_MODE, key()) }
        val ct = cipher.doFinal(text.toByteArray(Charsets.UTF_8))
        val out = file.startWrite()
        try {
            out.write(cipher.iv.size)
            out.write(cipher.iv)
            out.write(ct)
            file.finishWrite(out)
        } catch (e: Exception) {
            file.failWrite(out); throw e
        }
        true
    } catch (e: Exception) {
        false
    }

    /** "" when nothing is saved, null when the file is there but can't be decrypted. */
    private fun read(file: AtomicFile): String? = try {
        if (!file.baseFile.exists()) "" else {
            val bytes = file.readFully()
            val ivLen = bytes[0].toInt()
            val iv = bytes.copyOfRange(1, 1 + ivLen)
            val cipher = Cipher.getInstance(TRANSFORM).apply {
                init(Cipher.DECRYPT_MODE, key(), GCMParameterSpec(128, iv))
            }
            String(cipher.doFinal(bytes, 1 + ivLen, bytes.size - 1 - ivLen), Charsets.UTF_8)
        }
    } catch (e: Exception) {
        null
    }

    /**
     * Set when the saved data couldn't be decrypted. Until the app restarts or everything is wiped, nothing
     * may replace or delete that file, so data that opens again later isn't lost to an ordinary save.
     */
    @Volatile private var dataUnreadable = false

    @JavascriptInterface @Synchronized
    fun save(json: String): Boolean =
        isUnlocked() && !dataUnreadable && json.length <= MAX_DATA && write(dataFile, json)

    /** The saved JSON, "" when there is none, or [UNREADABLE]. */
    @JavascriptInterface @Synchronized
    fun load(): String {
        if (!isUnlocked()) return ""
        val text = read(dataFile)
        dataUnreadable = text == null
        return text ?: UNREADABLE
    }

    @JavascriptInterface @Synchronized
    fun clear() { if (isUnlocked() && !dataUnreadable) shred(dataFile) }

    /**
     * Securely deletes the imported data:
     *  1. every copy of the encrypted files (including AtomicFile's temporary and backup copies) is
     *     overwritten with random bytes, flushed to storage, then deleted;
     *  2. the Keystore key that encrypted them is destroyed. Flash storage can keep old blocks after an
     *     overwrite, but without the key any leftover ciphertext can never be decrypted.
     * With keepSettings, the display settings (not imported data) are re-saved under a brand-new key.
     */
    @JavascriptInterface
    fun wipe(keepSettings: Boolean): Boolean = isUnlocked() && wipeNow(keepSettings)

    @Synchronized
    fun wipeNow(keepSettings: Boolean): Boolean {
        val settings = if (keepSettings) read(settingsFile).orEmpty() else ""
        dataUnreadable = false
        shred(dataFile)
        shred(settingsFile)
        val keyGone = try {
            val ks = KeyStore.getInstance(ANDROID_KEYSTORE).apply { load(null) }
            ks.deleteEntry(ALIAS)
            !ks.containsAlias(ALIAS)
        } catch (e: Exception) { false }
        if (settings.isNotEmpty()) write(settingsFile, settings)
        return keyGone && !dataFile.baseFile.exists()
    }

    private fun shred(file: AtomicFile) {
        val base = file.baseFile
        for (f in listOf(base, File(base.path + ".new"), File(base.path + ".bak"))) shredFile(f)
        file.delete()
    }

    private fun shredFile(f: File) {
        if (!f.exists()) return
        try {
            RandomAccessFile(f, "rws").use { raf ->
                val len = raf.length()
                val buf = ByteArray(8192)
                val rnd = SecureRandom()
                var pos = 0L
                while (pos < len) {
                    rnd.nextBytes(buf)
                    val n = minOf(buf.size.toLong(), len - pos).toInt()
                    raf.write(buf, 0, n)
                    pos += n
                }
                raf.fd.sync()
            }
        } catch (e: Exception) { /* still deleted below; the key is destroyed anyway */ }
        f.delete()
    }

    @JavascriptInterface @Synchronized
    fun saveSettings(json: String): Boolean = isUnlocked() && json.length <= MAX_SETTINGS && write(settingsFile, json)

    @JavascriptInterface @Synchronized
    fun loadSettings(): String = if (isUnlocked()) read(settingsFile).orEmpty() else ""

    private companion object {
        const val ANDROID_KEYSTORE = "AndroidKeyStore"
        const val ALIAS = "data_key"
        const val TRANSFORM = "AES/GCM/NoPadding"
        const val MAX_SETTINGS = 16 * 1024
        const val MAX_DATA = 48 * 1024 * 1024
        const val UNREADABLE = "!unreadable"
    }
}
