package app.walletwatch

import android.content.Context
import android.util.AtomicFile
import android.webkit.JavascriptInterface
import java.io.File
import java.io.RandomAccessFile
import java.security.KeyStore
import java.security.SecureRandom
import javax.crypto.Cipher
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec
import javax.crypto.spec.SecretKeySpec

/**
 * Encrypted storage for the dashboard, exposed to the page as window.SecureStore.
 *
 * Data is encrypted with AES-256-GCM using the data key, which exists only in memory while the app is unlocked:
 * it is recovered from the code or the phone's screen lock at each unlock (see [LockStore]). The ciphertext sits
 * in the app's private files folder, which is excluded from backups.
 *
 * Files written before the data key existed were encrypted with a Keystore key directly; [adoptOldFiles] moves
 * them to the data key at the first unlock and then destroys that old key.
 *
 * The page can only use it while the app is unlocked; the app itself can always erase everything with [wipeNow].
 */
class SecureStore(
    context: Context,
    private val isUnlocked: () -> Boolean,
    private val dataKey: () -> ByteArray?,
    /** Locks a replacement data key with the current unlock method; false keeps the old key. */
    private val rekey: (ByteArray) -> Boolean,
) {

    private val dataFile = AtomicFile(File(context.filesDir, "data.bin"))
    private val settingsFile = AtomicFile(File(context.filesDir, "settings.bin"))

    private fun write(file: AtomicFile, text: String, key: ByteArray? = dataKey()): Boolean = try {
        val cipher = Cipher.getInstance(TRANSFORM).apply { init(Cipher.ENCRYPT_MODE, SecretKeySpec(key ?: return false, "AES")) }
        val ct = cipher.doFinal(text.toByteArray(Charsets.UTF_8))
        val out = file.startWrite()
        try {
            out.write(MAGIC)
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
    private fun read(file: AtomicFile, key: ByteArray? = dataKey()): String? = try {
        if (!file.baseFile.exists()) "" else {
            val bytes = file.readFully()
            if (bytes[0] == MAGIC.toByte()) {
                val ivLen = bytes[1].toInt()
                val k = key ?: return null
                val cipher = Cipher.getInstance(TRANSFORM).apply {
                    init(Cipher.DECRYPT_MODE, SecretKeySpec(k, "AES"), GCMParameterSpec(128, bytes, 2, ivLen))
                }
                String(cipher.doFinal(bytes, 2 + ivLen, bytes.size - 2 - ivLen), Charsets.UTF_8)
            } else readOld(bytes)
        }
    } catch (e: Exception) {
        null
    }

    /** The format before the data key: the IV length, the IV, then ciphertext under the old Keystore key. */
    private fun readOld(bytes: ByteArray): String {
        val key = (KeyStore.getInstance(ANDROID_KEYSTORE).apply { load(null) }.getEntry(OLD_ALIAS, null) as KeyStore.SecretKeyEntry).secretKey
        val ivLen = bytes[0].toInt()
        val cipher = Cipher.getInstance(TRANSFORM).apply { init(Cipher.DECRYPT_MODE, key as SecretKey, GCMParameterSpec(128, bytes, 1, ivLen)) }
        return String(cipher.doFinal(bytes, 1 + ivLen, bytes.size - 1 - ivLen), Charsets.UTF_8)
    }

    private fun isOld(file: AtomicFile) = file.baseFile.exists() && file.readFully().let { it.isNotEmpty() && it[0] != MAGIC.toByte() }

    /**
     * Re-encrypts files in the old format with the data key, then destroys the old Keystore key. A file that can't
     * be read is left as it is (with the old key) so nothing is lost; the page then reports it.
     */
    @Synchronized
    fun adoptOldFiles(): Boolean {
        var allMoved = true
        for (f in listOf(dataFile, settingsFile)) {
            if (!isOld(f)) continue
            val text = try { readOld(f.readFully()) } catch (e: Exception) { null }
            if (text == null || !write(f, text)) allMoved = false
        }
        if (allMoved) deleteOldKey()
        return allMoved
    }

    private fun deleteOldKey() = try {
        KeyStore.getInstance(ANDROID_KEYSTORE).apply { load(null) }.deleteEntry(OLD_ALIAS)
    } catch (_: Exception) { }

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
        val key = dataKey() ?: return "" // locked meanwhile, which isn't an unreadable file
        val text = read(dataFile, key)
        dataUnreadable = text == null
        return text ?: UNREADABLE
    }

    @JavascriptInterface @Synchronized
    fun clear() { if (isUnlocked() && !dataUnreadable) shred(dataFile) }

    /**
     * Securely deletes the imported data:
     *  1. every copy of the encrypted files (including AtomicFile's temporary and backup copies) is
     *     overwritten with random bytes, flushed to storage, then deleted;
     *  2. the data key that encrypted them is replaced by a new one (and any old-format key destroyed). Flash
     *     storage can keep old blocks after an overwrite, but without that key leftover ciphertext can't be decrypted.
     * With keepSettings, the display settings (not imported data) are re-saved under the new key.
     */
    @JavascriptInterface
    fun wipe(keepSettings: Boolean): Boolean = isUnlocked() && wipeNow(keepSettings, newKey = true)

    /** [newKey] false when the caller forgets the unlock method too, so there is nothing to lock a new key with. */
    @Synchronized
    fun wipeNow(keepSettings: Boolean, newKey: Boolean): Boolean {
        val settings = if (keepSettings) read(settingsFile).orEmpty() else ""
        dataUnreadable = false
        shred(dataFile)
        shred(settingsFile)
        deleteOldKey()
        val fresh = if (newKey) ByteArray(32).also { SecureRandom().nextBytes(it) } else null
        val keyGone = fresh != null && rekey(fresh) || !newKey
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
        } catch (e: Exception) { /* still deleted below; the key is replaced anyway */ }
        f.delete()
    }

    @JavascriptInterface @Synchronized
    fun saveSettings(json: String): Boolean = isUnlocked() && json.length <= MAX_SETTINGS && write(settingsFile, json)

    @JavascriptInterface @Synchronized
    fun loadSettings(): String = if (isUnlocked()) read(settingsFile).orEmpty() else ""

    companion object {
        fun newDataKey() = ByteArray(32).also { SecureRandom().nextBytes(it) }
        private const val ANDROID_KEYSTORE = "AndroidKeyStore"
        private const val OLD_ALIAS = "data_key"
        private const val TRANSFORM = "AES/GCM/NoPadding"
        /** First byte of a file encrypted with the data key; old files start with their IV length (12). */
        private const val MAGIC = 0x57
        private const val MAX_SETTINGS = 16 * 1024
        private const val MAX_DATA = 48 * 1024 * 1024
        private const val UNREADABLE = "!unreadable"
    }
}
