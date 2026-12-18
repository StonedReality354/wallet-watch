package app.walletwatch

import android.annotation.SuppressLint
import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.ClipData
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.content.res.Resources
import android.animation.ValueAnimator
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.SystemClock
import android.provider.OpenableColumns
import android.provider.Settings
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyPermanentlyInvalidatedException
import android.security.keystore.KeyProperties
import android.util.Base64
import android.text.SpannableString
import android.text.Spanned
import android.text.style.ForegroundColorSpan
import android.view.Gravity
import android.view.View
import android.view.animation.AccelerateDecelerateInterpolator
import android.view.animation.DecelerateInterpolator
import android.view.ViewGroup
import android.view.WindowManager
import android.webkit.CookieManager
import android.webkit.JavascriptInterface
import android.webkit.RenderProcessGoneDetail
import android.webkit.ValueCallback
import android.webkit.WebChromeClient
import android.webkit.WebResourceRequest
import android.webkit.WebResourceResponse
import android.webkit.WebSettings
import android.webkit.WebStorage
import android.webkit.WebView
import android.webkit.WebViewClient
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.TextView
import android.widget.Toast
import androidx.activity.OnBackPressedCallback
import androidx.activity.SystemBarStyle
import androidx.activity.enableEdgeToEdge
import androidx.activity.viewModels
import androidx.activity.result.contract.ActivityResultContract
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import androidx.biometric.BiometricManager
import androidx.biometric.BiometricManager.Authenticators.BIOMETRIC_STRONG
import androidx.biometric.BiometricManager.Authenticators.DEVICE_CREDENTIAL
import androidx.biometric.BiometricPrompt
import androidx.core.content.ContextCompat
import androidx.core.content.FileProvider
import androidx.core.content.edit
import androidx.core.graphics.toColorInt
import androidx.core.view.ViewCompat
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.ViewModel
import androidx.webkit.WebViewAssetLoader
import app.walletwatch.LockStore.Companion.BIOMETRIC
import app.walletwatch.LockStore.Companion.PATTERN
import app.walletwatch.LockStore.Companion.PIN
import org.json.JSONArray
import org.json.JSONObject
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.InputStream
import java.nio.ByteBuffer
import java.nio.charset.CharacterCodingException
import java.nio.charset.Charset
import java.nio.charset.CodingErrorAction
import java.security.KeyStore
import java.security.SecureRandom
import java.util.Locale
import java.util.concurrent.Executors
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey

class MainActivity : AppCompatActivity() {

    private lateinit var root: FrameLayout
    private lateinit var web: WebView
    private lateinit var lockHost: FrameLayout
    private lateinit var ui: LockUi
    private lateinit var lockStore: LockStore
    private lateinit var store: SecureStore
    private val worker = Executors.newSingleThreadExecutor()

    @Volatile private var unlocked = false
        set(v) { field = v; pageBack.isEnabled = v }

    /** The data key, only in memory and only from an unlock until the app locks again. */
    @Volatile private var dataKey: ByteArray? = null

    /** A data key waiting for a new unlock method: a first run, or after "Forgot your code?". */
    private var pendingKey: ByteArray? = null
    private var pageLoaded = false
    private var webGone = false
    private var authInProgress = false
    private var pickingFile = false
    @Volatile private var pendingLogo: String? = null
    private var stoppedAt = 0L
    private var lightScheme = false
    private var countdown: Runnable? = null
    private var splash: View? = null
    private val endSplash = Runnable { finishSplash() }
    private var splashMinDone = false
    private var webWarm = false
    private val splashMin = Runnable { splashMinDone = true; if (webWarm) finishSplash() }

    /** Back cancels a lock change in progress; otherwise the system handles it (with predictive back). */
    private val backDuringChange = object : OnBackPressedCallback(false) {
        override fun handleOnBackPressed() = finishChange(false)
    }

    private var changeFlow = false
        set(v) { field = v; backDuringChange.isEnabled = v }

    /**
     * While unlocked, Back (the gesture or the button) goes to the page: it closes a dialog, leaves Settings,
     * or on the dashboard asks whether to exit or lock. Before the page can answer, Back works as usual.
     */
    private val pageBack = object : OnBackPressedCallback(false) {
        override fun handleOnBackPressed() {
            web.evaluateJavascript("typeof appBack==='function'&&appBack()===true") { r ->
                if (r != "true" && unlocked && !isFinishing) systemBack()
            }
        }
    }

    private fun systemBack() {
        pageBack.isEnabled = false
        onBackPressedDispatcher.onBackPressed()
        pageBack.isEnabled = unlocked
    }

    /**
     * Language of the native screens: a code from the page's Settings, or empty to follow the phone.
     * It is kept in plain preferences because the lock screen needs it before anything is decrypted.
     */
    private val uiPrefs by lazy { getSharedPreferences("ui", MODE_PRIVATE) }
    private var tx: Context = this
    private fun s(id: Int, vararg a: Any): String = tx.getString(id, *a)

    private fun refreshLang() {
        val code = uiPrefs.getString("lang", "").orEmpty()
        tx = if (code in LANGS) createConfigurationContext(Configuration(resources.configuration).apply {
            setLocale(Locale.forLanguageTag(code))
        }) else this
        ui.tr = tx
        lockHost.layoutDirection =
            if (tx.getString(R.string.lang_code) in RTL_LANGS) View.LAYOUT_DIRECTION_RTL else View.LAYOUT_DIRECTION_LTR
    }

    private val assetLoader by lazy {
        WebViewAssetLoader.Builder()
            .addPathHandler("/assets/", WebViewAssetLoader.AssetsPathHandler(this))
            .build()
    }

    /**
     * Picked files are read here, off the main thread; the page itself never gets file access.
     * Text files (CSV, OFX, QIF) go to the page as text; PDFs and binary spreadsheets go as base64 for the page's own readers. At most
     * [MAX_FILES] are read per pick; the page is told how many were left out.
     */
    private val pickFile = registerForActivityResult(ActivityResultContracts.OpenMultipleDocuments()) { uris: List<Uri> ->
        pickingFile = false
        if (uris.isEmpty() || !unlocked) return@registerForActivityResult
        val picked = uris.take(MAX_FILES)
        val leftOut = uris.size - picked.size
        worker.execute {
            val files = JSONArray()
            var failed = 0
            var tooLarge = false
            var tooMuch = false
            var total = 0L
            for (uri in picked) {
                try {
                    val bytes = contentResolver.openInputStream(uri)?.use { readLimited(it) }
                    if (bytes == null) { failed++; continue }
                    if (total + bytes.size > MAX_TOTAL_BYTES) { tooMuch = true; break }
                    total += bytes.size
                    if (isPdf(bytes) || isBinarySheet(bytes)) {
                        files.put(JSONObject().put("name", displayName(uri) ?: if (isPdf(bytes)) "statement.pdf" else "statement.xlsx")
                            .put("b64", Base64.encodeToString(bytes, Base64.NO_WRAP)))
                    } else {
                        files.put(JSONObject().put("name", displayName(uri) ?: "statement.csv")
                            .put("text", decodeText(bytes)))
                    }
                } catch (e: FileTooLarge) {
                    tooLarge = true
                    failed++
                } catch (e: Exception) {
                    failed++
                }
            }
            runOnUiThread {
                if (!unlocked || isDestroyed) return@runOnUiThread
                when {
                    tooMuch -> toast(s(R.string.too_much_data))
                    tooLarge -> toast(s(R.string.file_too_large, MAX_FILE_BYTES / 1024 / 1024))
                }
                when {
                    files.length() > 0 -> web.evaluateJavascript("window.importFilesFromApp($files, $leftOut)", null)
                    failed > 0 && !tooLarge && !tooMuch -> toast(s(R.string.file_unreadable))
                }
            }
        }
    }

    /**
     * Bytes the page asked to export, held only until the user picks where to save them. Kept in a
     * ViewModel so a restart while the Save dialog is open (font size, display size or language changed) keeps them.
     */
    class ExportHolder : ViewModel() { var bytes: ByteArray? = null }
    private val exportHolder: ExportHolder by viewModels()
    private var pendingExport: ByteArray?
        get() = exportHolder.bytes
        set(v) { exportHolder.bytes = v }

    private val saveFile = registerForActivityResult(SaveDocument()) { uri: Uri? ->
        pickingFile = false
        val bytes = pendingExport
        pendingExport = null
        if (uri == null || bytes == null) return@registerForActivityResult
        worker.execute {
            val ok = try {
                contentResolver.openOutputStream(uri, "wt")?.use { it.write(bytes) } != null
            } catch (e: Exception) { false }
            runOnUiThread { if (!isDestroyed) toast(s(if (ok) R.string.export_saved else R.string.export_failed)) }
        }
    }

    /** The share sheet counts as a picker, so the app doesn't lock while it is open. */
    private val shareSheet = registerForActivityResult(ActivityResultContracts.StartActivityForResult()) { pickingFile = false }

    private class SaveDocument : ActivityResultContract<Array<String>, Uri?>() {
        override fun createIntent(context: Context, input: Array<String>) =
            Intent(Intent.ACTION_CREATE_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE)
                .setType(input[1]).putExtra(Intent.EXTRA_TITLE, input[0])

        override fun parseResult(resultCode: Int, intent: Intent?): Uri? =
            if (resultCode == Activity.RESULT_OK) intent?.data else null
    }

    private fun exportName(name: String): String =
        name.replace(Regex("[^A-Za-z0-9._-]"), "_").trimStart('.').take(80).ifEmpty { "wallet-watch" }

    private fun isPdf(b: ByteArray): Boolean {
        val head = String(b, 0, minOf(b.size, 1024), Charsets.ISO_8859_1)
        return head.contains("%PDF-")
    }

    /** A zip (an .xlsx workbook) or the old Office format (an .xls file, or a workbook locked with a password). */
    private fun isBinarySheet(b: ByteArray): Boolean {
        if (b.size < 4) return false
        val zip = b[0] == 0x50.toByte() && b[1] == 0x4B.toByte() && b[2] == 3.toByte() && b[3] == 4.toByte()
        val ole = b[0] == 0xD0.toByte() && b[1] == 0xCF.toByte() && b[2] == 0x11.toByte() && b[3] == 0xE0.toByte()
        return zip || ole
    }

    /** UTF-16 with a byte order mark, else UTF-8, else Windows-1252 (common in older bank exports). */
    private fun decodeText(b: ByteArray): String {
        val bom16 = b.size >= 2 && ((b[0] == 0xFF.toByte() && b[1] == 0xFE.toByte()) || (b[0] == 0xFE.toByte() && b[1] == 0xFF.toByte()))
        if (bom16) return String(b, Charsets.UTF_16)
        return try {
            Charsets.UTF_8.newDecoder()
                .onMalformedInput(CodingErrorAction.REPORT).onUnmappableCharacter(CodingErrorAction.REPORT)
                .decode(ByteBuffer.wrap(b)).toString()
        } catch (e: CharacterCodingException) {
            String(b, Charset.forName("windows-1252"))
        }
    }

    private fun displayName(uri: Uri): String? = try {
        contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use { c ->
            if (c.moveToFirst()) c.getString(0) else null
        }
    } catch (e: Exception) { null }

    override fun onCreate(savedInstanceState: Bundle?) {
        enableEdgeToEdge(SystemBarStyle.dark(Color.TRANSPARENT), SystemBarStyle.dark(Color.TRANSPARENT))
        super.onCreate(savedInstanceState)

        // Hide the app from screenshots, screen recording and the recent-apps preview.
        window.setFlags(WindowManager.LayoutParams.FLAG_SECURE, WindowManager.LayoutParams.FLAG_SECURE)

        lockStore = LockStore(applicationContext)
        // Other apps' windows can't be drawn over this one, and touches through any that remain are ignored.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) window.setHideOverlayWindows(true)
        root = FrameLayout(this).apply { filterTouchesWhenObscured = true }
        web = WebView(this).apply { visibility = View.INVISIBLE; setBackgroundColor(NIGHT) }
        lockHost = FrameLayout(this).apply { setBackgroundColor(NIGHT); isClickable = true }
        ui = LockUi(this, lockHost).apply { shuffle = uiPrefs.getBoolean("shufflePad", false) }
        refreshLang()
        root.addView(web, FrameLayout.LayoutParams(-1, -1))
        root.addView(lockHost, FrameLayout.LayoutParams(-1, -1))
        ViewCompat.setOnApplyWindowInsetsListener(root) { v, insets ->
            val b = insets.getInsets(
                WindowInsetsCompat.Type.systemBars() or WindowInsetsCompat.Type.displayCutout() or WindowInsetsCompat.Type.ime()
            )
            v.setPadding(b.left, b.top, b.right, b.bottom)
            WindowInsetsCompat.CONSUMED
        }
        setContentView(root)
        applyBars(false)
        setupWebView()
        onBackPressedDispatcher.addCallback(this, pageBack)
        onBackPressedDispatcher.addCallback(this, backDuringChange)
        showSplash()
        worker.execute { File(cacheDir, SHARE_DIR).deleteRecursively() } // left from an earlier share
    }

    override fun onStart() {
        super.onStart()
        // Left in the file picker too long: lock before anything is shown again.
        if (unlocked && pickingFile && SystemClock.elapsedRealtime() - stoppedAt > PICKER_GRACE_MS) lock()
        if (!unlocked && !authInProgress && splash == null) startUnlock()
    }

    override fun onStop() {
        super.onStop()
        if (isChangingConfigurations) return
        // Lock as soon as the app leaves the screen, except for the file picker and the system unlock prompt.
        if (pickingFile || authInProgress) stoppedAt = SystemClock.elapsedRealtime() else {
            lock()
            // Switching the home-screen entry closes the window it was opened from, so wait until the app is left.
            pendingLogo?.let { pendingLogo = null; applyLauncherLogo(it) }
        }
    }

    override fun onDestroy() {
        if (!webGone) web.destroy()
        worker.shutdown()
        super.onDestroy()
    }

    private val onScreen get() = lifecycle.currentState.isAtLeast(Lifecycle.State.STARTED)

    // ---------- loading screen ----------

    /** The default logo and the app name, shown before the app lock starts: for at least [SPLASH_MS], until the
     *  browser engine has started (a blank page, while nothing is decrypted), and never longer than [SPLASH_MAX_MS]. */
    private fun showSplash() {
        val dp = resources.displayMetrics.density
        val name = getString(R.string.app_name)
        val label = SpannableString(name).apply {
            val gap = name.lastIndexOf(' ')
            if (gap > 0) setSpan(ForegroundColorSpan(ROSE), gap + 1, name.length, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
        }
        val logo = ImageView(this).apply {
            setImageResource(R.drawable.ic_logo_a_fg)
            importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
        }
        val title = TextView(this).apply {
            text = label
            setTextColor(Color.WHITE)
            textSize = 32f
            letterSpacing = -0.01f
            typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
            gravity = Gravity.CENTER
            translationY = 120 * dp
            alpha = 0f
        }
        val pill = { c: Int -> GradientDrawable().apply { cornerRadius = 2 * dp; setColor(c) } }
        val fill = View(this).apply { background = pill(ROSE) }
        val bar = FrameLayout(this).apply {
            background = pill(Color.argb(64, Color.red(ROSE), Color.green(ROSE), Color.blue(ROSE)))
            importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
            translationY = 136 * dp
            addView(fill, FrameLayout.LayoutParams(0, -1, Gravity.START))
        }
        val size = (240 * dp).toInt()
        splash = FrameLayout(this).apply {
            setBackgroundColor(NIGHT)
            isClickable = true
            addView(logo, FrameLayout.LayoutParams(size, size, Gravity.CENTER))
            addView(title, FrameLayout.LayoutParams(-2, -2, Gravity.CENTER))
            addView(bar, FrameLayout.LayoutParams((160 * dp).toInt(), (4 * dp).toInt(), Gravity.CENTER))
        }.also {
            addContentView(it, ViewGroup.LayoutParams(-1, -1))
            it.postDelayed(splashMin, SPLASH_MS)
            it.postDelayed(endSplash, SPLASH_MAX_MS)
            web.loadUrl("about:blank")
        }
        animateSplash(logo, title, fill, dp)
    }

    /** The logo fades and grows in from nothing across the loading time, the name rises in partway through,
     *  and the light blue loading bar under it fills across the loading time. */
    private fun animateSplash(logo: View, title: View, fill: View, dp: Float) {
        logo.alpha = 0f
        logo.scaleX = 0.6f
        logo.scaleY = 0.6f
        logo.animate().alpha(1f).scaleX(1f).scaleY(1f).setDuration(SPLASH_MS - 300)
            .setInterpolator(DecelerateInterpolator(1.5f)).start()
        title.animate().alpha(1f).translationY(96 * dp).setStartDelay(300).setDuration(900)
            .setInterpolator(DecelerateInterpolator(2f)).start()
        ValueAnimator.ofFloat(0f, 1f).apply {
            duration = SPLASH_MS - 250
            interpolator = AccelerateDecelerateInterpolator()
            addUpdateListener { a ->
                fill.layoutParams = fill.layoutParams.apply { width = ((160 * dp) * (a.animatedValue as Float)).toInt() }
            }
            start()
        }
    }

    private fun finishSplash() {
        val v = splash ?: return
        splash = null
        v.removeCallbacks(endSplash); v.removeCallbacks(splashMin)
        v.animate().alpha(0f).setDuration(250).withEndAction { (v.parent as? ViewGroup)?.removeView(v) }
        if (onScreen && !unlocked && !authInProgress) startUnlock()
    }

    // ---------- lock state ----------

    private fun showLockLayer() {
        stopCountdown()
        applyBars(false)
        web.visibility = View.INVISIBLE
        lockHost.visibility = View.VISIBLE
    }

    private fun hideLockLayer() {
        stopCountdown()
        applyBars(lightScheme)
        lockHost.visibility = View.GONE
        ui.clear()
        web.visibility = View.VISIBLE
    }

    private fun lock() {
        unlocked = false
        changeFlow = false
        val k = dataKey; dataKey = null; k?.fill(0)
        pendingKey?.fill(0); pendingKey = null
        lockStore.forget()
        showLockLayer()
        showLockedMessage()
        // The page's timers and work stop until the next unlock.
        web.onPause()
        web.pauseTimers()
    }

    private fun onUnlocked(key: ByteArray) {
        if (!onScreen) { lock(); return }
        if (dataKey !== key) { dataKey?.fill(0); dataKey = key }
        unlocked = true
        web.resumeTimers()
        web.onResume()
        hideLockLayer()
        if (!pageLoaded) {
            pageLoaded = true
            web.loadUrl(PAGE_URL) // data is only decrypted after the first unlock
        }
    }

    private fun showLockedMessage() = ui.showMessage(
        s(R.string.locked_title), s(R.string.locked_body), s(R.string.unlock) to { startUnlock() }
    )

    private fun deviceSecure() =
        BiometricManager.from(this).canAuthenticate(BIOMETRIC_STRONG or DEVICE_CREDENTIAL) == BiometricManager.BIOMETRIC_SUCCESS

    private fun biometricAvailable() =
        BiometricManager.from(this).canAuthenticate(BIOMETRIC_STRONG) == BiometricManager.BIOMETRIC_SUCCESS

    // ---------- unlocking ----------

    private fun startUnlock() {
        showLockLayer()
        val m = lockStore.method
        when {
            m == null -> showChooser(firstRun = true)
            m == BIOMETRIC -> biometricUnlock()
            else -> secretUnlock(m)
        }
    }

    private fun biometricUnlock() {
        if (!deviceSecure()) {
            ui.showMessage(s(R.string.no_lock_title), s(R.string.no_lock), s(R.string.open_settings) to { openSecuritySettings() })
            return
        }
        if (!lockStore.hasScreenCopy) { // set up before the data key existed: unlock as before, then move the data over
            systemPrompt(s(R.string.unlock_title), s(R.string.unlock_subtitle), BIOMETRIC_STRONG or DEVICE_CREDENTIAL,
                onOk = {
                    val key = SecureStore.newDataKey()
                    worker.execute {
                        val ok = lockStore.ensureScreenCopy(key)
                        if (ok) { dataKey = key; store.adoptOldFiles(); deleteProofKey() }
                        runOnUiThread { if (ok) onUnlocked(key) else { toast(s(R.string.auth_unavailable)); showLockedMessage() } }
                    }
                },
                onErr = { showLockedMessage() })
            return
        }
        screenPrompt(s(R.string.unlock_title), s(R.string.unlock_subtitle), BIOMETRIC_STRONG or DEVICE_CREDENTIAL,
            onOk = { key -> onUnlocked(key) }, onErr = { showLockedMessage() })
    }

    private fun openSecuritySettings() {
        try {
            startActivity(Intent(Settings.ACTION_SECURITY_SETTINGS))
        } catch (e: ActivityNotFoundException) {
            try { startActivity(Intent(Settings.ACTION_SETTINGS)) } catch (_: ActivityNotFoundException) { }
        }
    }

    private fun secretUnlock(m: String) {
        lateinit var entry: LockUi.Entry
        entry = ui.showEntry(
            m, s(if (m == PATTERN) R.string.draw_pattern else R.string.enter_code), s(R.string.unlock_title),
            listOf(s(if (m == PATTERN) R.string.forgot_pattern else R.string.forgot_code) to { forgot(m) }),
            LockStore.LEGACY_MIN_LEN, LockStore.MIN_LEN // six circles shown; an old shorter code is still accepted once
        ) { secret ->
            check(m, entry, secret) { key ->
                // a code or pattern from before the 6-digit minimum works once more, then has to be replaced
                if (length(m, secret) < LockStore.MIN_LEN) setupMethod(m, key, onDone = { onUnlocked(it) }, onCancel = { }, reason = s(R.string.longer_needed))
                else onUnlocked(key)
            }
        }
        if (lockStore.lockoutRemainingMs() > 0) startCountdown(entry)
    }

    private fun length(m: String, secret: String) = if (m == PATTERN) secret.split("-").size else secret.length

    /**
     * Checks [secret] off the main thread and recovers the data key, then runs [onOk] with it or shows what went
     * wrong. A code or pattern from before the data key existed gets a new data key here, and the data moves to it.
     */
    private fun check(m: String, entry: LockUi.Entry, secret: String, onOk: (ByteArray) -> Unit) {
        if (lockStore.lockoutRemainingMs() > 0) { startCountdown(entry); return }
        entry.setEnabled(false); entry.setStatus(s(R.string.checking))
        worker.execute {
            var broken = false
            var key = try { lockStore.unlock(secret) } catch (e: Exception) { broken = true; null }
            if (key != null) try {
                if (key.isEmpty()) {
                    key = SecureStore.newDataKey()
                    lockStore.setSecret(m, secret, key)
                    dataKey = key
                    store.adoptOldFiles()
                }
                if (deviceSecure()) lockStore.ensureScreenCopy(key) else lockStore.dropScreenCopy()
            } catch (e: Exception) { broken = true; key = null }
            runOnUiThread {
                if (!entry.isCurrent) return@runOnUiThread // the screen changed (e.g. the app was locked) meanwhile
                entry.setEnabled(true)
                when {
                    key != null -> onOk(key)
                    broken -> entry.fail(s(R.string.auth_unavailable))
                    lockStore.lockoutRemainingMs() > 0 ->
                        { entry.fail(s(if (m == PATTERN) R.string.wrong_pattern else R.string.wrong_code)); startCountdown(entry) }
                    lockStore.attemptsLeft() <= 2 -> lockStore.attemptsLeft().let { n ->
                        entry.fail(tx.resources.getQuantityString(
                            if (m == PATTERN) R.plurals.wrong_pattern_left else R.plurals.wrong_code_left, n, n))
                    }
                    else -> entry.fail(s(if (m == PATTERN) R.string.wrong_pattern_retry else R.string.wrong_code_retry))
                }
            }
        }
    }

    private fun startCountdown(entry: LockUi.Entry) {
        stopCountdown()
        entry.setEnabled(false)
        val tick = object : Runnable {
            override fun run() {
                if (!entry.isCurrent) { countdown = null; return }
                val left = lockStore.lockoutRemainingMs()
                if (left <= 0) { entry.setEnabled(true); entry.setStatus(""); countdown = null; return }
                val secs = ((left + 999) / 1000).toInt()
                entry.setStatus(
                    s(R.string.too_many,
                        if (secs >= 60) s(R.string.time_min_sec, secs / 60, secs % 60) else s(R.string.time_sec, secs)), true
                )
                lockHost.postDelayed(this, 1000)
            }
        }
        countdown = tick
        lockHost.postDelayed(tick, 1100) // let the "wrong" message show first
    }

    private fun stopCountdown() { countdown?.let { lockHost.removeCallbacks(it) }; countdown = null }

    /**
     * The phone's own screen lock opens the screen-lock copy of the data key, so a new method can be chosen and the
     * data kept. The old code keeps working until a new method is saved.
     */
    private fun forgot(m: String) {
        val title = s(if (m == PATTERN) R.string.forgot_pattern else R.string.forgot_code)
        val back = { secretUnlock(m) }
        val canReset = deviceSecure() && (lockStore.hasScreenCopy || lockStore.legacy)
        if (canReset) {
            ui.showMessage(
                title, s(R.string.forgot_body_secure),
                s(R.string.use_screen_lock) to {
                    if (lockStore.hasScreenCopy) {
                        screenPrompt(s(R.string.reset_lock_title), s(R.string.reset_lock_sub), DEVICE_CREDENTIAL,
                            onOk = { key -> lockStore.clearLockout(); pendingKey = key; showChooser(firstRun = false) },
                            onErr = back)
                    } else {
                        systemPrompt(s(R.string.reset_lock_title), s(R.string.reset_lock_sub), DEVICE_CREDENTIAL,
                            onOk = { lockStore.clearLockout(); pendingKey = SecureStore.newDataKey(); showChooser(firstRun = false) },
                            onErr = back)
                    }
                },
                s(R.string.back) to back
            )
        } else {
            ui.showMessage(
                title, s(R.string.forgot_body_nolock),
                s(R.string.erase_start_again) to { confirmErase(back) },
                s(R.string.back) to back
            )
        }
    }

    /** Android erased the screen-lock key (the phone's screen lock was removed), so the data can't be opened. */
    private fun showKeyLost() {
        ui.showMessage(
            s(R.string.key_lost_title), s(R.string.key_lost),
            s(R.string.erase_start_again) to { confirmErase { showKeyLost() } },
            s(R.string.open_settings) to { openSecuritySettings() }
        )
    }

    private fun confirmErase(back: () -> Unit) {
        AlertDialog.Builder(this)
            .setTitle(s(R.string.erase_title))
            .setMessage(s(R.string.erase_body))
            .setNegativeButton(s(R.string.cancel)) { _, _ -> back() }
            .setPositiveButton(s(R.string.erase)) { _, _ ->
                store.wipeNow(keepSettings = false, newKey = false) // overwrite and delete; the keys go below
                web.loadUrl("about:blank")
                clearWebData()
                lockStore.clearAll()
                deleteProofKey()
                uiPrefs.edit { clear() }; ui.shuffle = false; refreshLang()
                pageLoaded = false // the page is loaded afresh, so nothing old stays in memory
                showChooser(firstRun = true)
            }
            .setOnCancelListener { back() }
            .create()
            .apply {
                window?.setFlags(WindowManager.LayoutParams.FLAG_SECURE, WindowManager.LayoutParams.FLAG_SECURE)
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) window?.setHideOverlayWindows(true)
                show()
                window?.decorView?.filterTouchesWhenObscured = true
            }
    }

    // ---------- choosing and setting up a method ----------

    private fun showChooser(firstRun: Boolean) {
        val key = pendingKey ?: SecureStore.newDataKey().also { pendingKey = it }
        ui.showChooser(
            s(R.string.choose_title),
            (if (firstRun) s(R.string.choose_intro) + " " else "") + s(R.string.choose_body),
            biometricAvailable(), null,
            onPick = { m ->
                setupMethod(m, key, onDone = { pendingKey = null; onUnlocked(it) }, onCancel = { showChooser(firstRun) })
            },
            onCancel = null
        )
    }

    /**
     * Saves [m] as the unlock method, with [key] as the data key it protects. Data still in the old format moves to
     * the key once the new method is saved, never before, so leaving halfway keeps the old way in working.
     * With [reason], the method has to be replaced: the reason is shown and there is no Cancel.
     */
    private fun setupMethod(m: String, key: ByteArray, onDone: (ByteArray) -> Unit, onCancel: () -> Unit, reason: String? = null) {
        if (m == BIOMETRIC) {
            worker.execute {
                val ok = lockStore.ensureScreenCopy(key, force = true)
                runOnUiThread {
                    if (!ok) { toast(s(R.string.auth_unavailable)); onCancel(); return@runOnUiThread }
                    screenPrompt(s(R.string.bio_setup_title), s(R.string.bio_setup_sub), BIOMETRIC_STRONG,
                        onOk = {
                            worker.execute {
                                lockStore.setBiometric()
                                dataKey = key; store.adoptOldFiles(); deleteProofKey()
                                runOnUiThread { onDone(key) }
                            }
                        },
                        onErr = onCancel)
                }
            }
            return
        }
        val pin = m == PIN
        val links = if (reason == null) listOf(s(R.string.cancel) to onCancel) else emptyList()
        lateinit var first: LockUi.Entry
        first = ui.showEntry(
            m, s(if (pin) R.string.create_code else R.string.draw_new_pattern),
            reason ?: s(if (pin) R.string.code_hint else R.string.pattern_hint),
            links, LockStore.MIN_LEN
        ) { s1 ->
            if (pin && isWeakCode(s1)) { first.fail(s(R.string.weak_code)); return@showEntry }
            lateinit var second: LockUi.Entry
            second = ui.showEntry(
                m, s(if (pin) R.string.enter_again else R.string.draw_again), s(R.string.make_sure),
                listOf(s(R.string.start_over) to { setupMethod(m, key, onDone, onCancel, reason) }) + links,
                LockStore.MIN_LEN
            ) { s2 ->
                if (s2 != s1) {
                    second.fail(s(if (pin) R.string.codes_no_match else R.string.patterns_no_match))
                    lockHost.postDelayed({ if (second.isCurrent) setupMethod(m, key, onDone, onCancel, reason) }, 900)
                    return@showEntry
                }
                second.setEnabled(false); second.setStatus(s(R.string.saving))
                worker.execute {
                    lockStore.setSecret(m, s1, key)
                    if (deviceSecure()) lockStore.ensureScreenCopy(key, force = true) else lockStore.dropScreenCopy()
                    dataKey = key; store.adoptOldFiles(); deleteProofKey()
                    runOnUiThread { if (second.isCurrent) onDone(key) }
                }
            }
        }
    }

    private fun isWeakCode(c: String): Boolean {
        if (c.all { it == c[0] }) return true
        val d = c.map { it - '0' }
        val up = d.zipWithNext().all { (a, b) -> b == (a + 1) % 10 }
        val down = d.zipWithNext().all { (a, b) -> b == (a + 9) % 10 }
        return up || down
    }

    // ---------- changing the method from Settings ----------

    private fun changeLock(target: String) {
        if (!unlocked || changeFlow || target !in listOf(BIOMETRIC, PIN, PATTERN)) return
        if (target == BIOMETRIC && !biometricAvailable()) {
            toast(s(R.string.opt_bio_off)); return
        }
        changeFlow = true
        showLockLayer()
        verifyCurrent(
            onOk = { key -> setupMethod(target, key, onDone = { finishChange(true) }, onCancel = { finishChange(false) }) },
            onCancel = { finishChange(false) }
        )
    }

    private fun verifyCurrent(onOk: (ByteArray) -> Unit, onCancel: () -> Unit) {
        val m = lockStore.method ?: BIOMETRIC
        if (m == BIOMETRIC) {
            screenPrompt(s(R.string.confirm_title), s(R.string.confirm_sub),
                BIOMETRIC_STRONG or DEVICE_CREDENTIAL, onOk = onOk, onErr = onCancel)
            return
        }
        lateinit var entry: LockUi.Entry
        entry = ui.showEntry(
            m, s(if (m == PATTERN) R.string.draw_current_pattern else R.string.enter_current_code),
            s(R.string.confirm_body),
            listOf(s(R.string.cancel) to onCancel), LockStore.LEGACY_MIN_LEN, LockStore.MIN_LEN // six circles shown; an old shorter code is still accepted once
        ) { secret -> check(m, entry, secret, onOk) }
        if (lockStore.lockoutRemainingMs() > 0) startCountdown(entry)
    }

    private fun finishChange(changed: Boolean) {
        if (!changeFlow) return
        changeFlow = false
        if (!onScreen) { lock(); return }
        hideLockLayer()
        if (changed) {
            val m = JSONObject.quote(lockStore.method ?: BIOMETRIC)
            web.evaluateJavascript("window.onLockChanged&&window.onLockChanged($m)", null)
            toast(s(R.string.lock_updated))
        }
    }

    // ---------- system prompts ----------

    /**
     * Asks the secure hardware to check a strong biometric or the screen lock, then opens the screen-lock copy of
     * the data key with the cipher it authorised. Without a real check the cipher doesn't work, so a faked
     * "success" can't unlock anything.
     */
    private fun screenPrompt(title: String, subtitle: String, authenticators: Int, onOk: (ByteArray) -> Unit, onErr: () -> Unit) {
        val cipher = lockStore.screenCipher()
        if (cipher == null) {
            if (lockStore.screenKeyLost) showKeyLost() else { toast(s(R.string.auth_unavailable)); onErr() }
            return
        }
        prompt(title, subtitle, authenticators, cipher) { c ->
            val key = c?.let { lockStore.openScreenCopy(it) }
            if (key != null) onOk(key) else onErr()
        }.also { if (!it) onErr() }
    }

    /**
     * For an app lock set up before the data key existed, which has no screen-lock copy yet: a throwaway key that
     * works only after the secure hardware checked the user proves the prompt was really passed.
     */
    private fun proofCipher(): Cipher? = try {
        val ks = KeyStore.getInstance(ANDROID_KEYSTORE).apply { load(null) }
        fun create(): SecretKey = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, ANDROID_KEYSTORE).run {
            init(
                KeyGenParameterSpec.Builder(AUTH_ALIAS, KeyProperties.PURPOSE_ENCRYPT)
                    .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                    .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                    .setKeySize(256)
                    .setUserAuthenticationRequired(true)
                    .setUserAuthenticationParameters(0, KeyProperties.AUTH_BIOMETRIC_STRONG or KeyProperties.AUTH_DEVICE_CREDENTIAL)
                    .build()
            )
            generateKey()
        }
        val key = (ks.getEntry(AUTH_ALIAS, null) as? KeyStore.SecretKeyEntry)?.secretKey ?: create()
        val cipher = Cipher.getInstance(AUTH_TRANSFORM)
        try {
            cipher.init(Cipher.ENCRYPT_MODE, key)
        } catch (e: KeyPermanentlyInvalidatedException) {
            ks.deleteEntry(AUTH_ALIAS)
            cipher.init(Cipher.ENCRYPT_MODE, create())
        }
        cipher
    } catch (e: Exception) {
        null
    }

    private fun deleteProofKey() = try {
        KeyStore.getInstance(ANDROID_KEYSTORE).apply { load(null) }.deleteEntry(AUTH_ALIAS)
    } catch (_: Exception) { }

    private fun systemPrompt(title: String, subtitle: String, authenticators: Int, onOk: () -> Unit, onErr: () -> Unit) {
        val cipher = proofCipher()
        if (cipher == null) { toast(s(R.string.auth_unavailable)); onErr(); return }
        prompt(title, subtitle, authenticators, cipher) { c ->
            val proven = try {
                c != null && c.doFinal(ByteArray(32).also { SecureRandom().nextBytes(it) }).isNotEmpty()
            } catch (e: Exception) { false }
            if (proven) onOk() else onErr()
        }
    }

    /** Shows the system prompt; [done] gets the authorised cipher, or null when it was cancelled or failed. */
    private fun prompt(title: String, subtitle: String, authenticators: Int, cipher: Cipher, done: (Cipher?) -> Unit): Boolean {
        authInProgress = true
        val p = BiometricPrompt(this, ContextCompat.getMainExecutor(this),
            object : BiometricPrompt.AuthenticationCallback() {
                override fun onAuthenticationSucceeded(result: BiometricPrompt.AuthenticationResult) {
                    authInProgress = false
                    if (!onScreen) lock() else done(result.cryptoObject?.cipher)
                }

                override fun onAuthenticationError(errorCode: Int, errString: CharSequence) {
                    authInProgress = false
                    if (onScreen) done(null) else lock()
                }
            })
        val info = BiometricPrompt.PromptInfo.Builder()
            .setTitle(title).setSubtitle(subtitle).setAllowedAuthenticators(authenticators)
        if (authenticators and DEVICE_CREDENTIAL == 0) info.setNegativeButtonText(s(R.string.cancel))
        return try { p.authenticate(info.build(), BiometricPrompt.CryptoObject(cipher)); true } catch (e: Exception) { authInProgress = false; false }
    }

    // ---------- web view ----------

    @SuppressLint("SetJavaScriptEnabled", "JavascriptInterface")
    private fun setupWebView() {
        WebView.setWebContentsDebuggingEnabled(BuildConfig.DEBUG)
        web.settings.apply {
            javaScriptEnabled = true
            domStorageEnabled = false // nothing is kept in unencrypted browser storage
            allowFileAccess = false
            allowContentAccess = false
            javaScriptCanOpenWindowsAutomatically = false
            setSupportMultipleWindows(false)
            setGeolocationEnabled(false)
            mixedContentMode = WebSettings.MIXED_CONTENT_NEVER_ALLOW
            cacheMode = WebSettings.LOAD_NO_CACHE
        }
        store = SecureStore(applicationContext, { unlocked }, { dataKey }) { k ->
            lockStore.rekey(k, deviceSecure()).also { ok -> if (ok) { val old = dataKey; dataKey = k; old?.fill(0) } }
        }
        web.addJavascriptInterface(store, "SecureStore")
        web.addJavascriptInterface(AppUi(), "AppUi")

        web.webViewClient = object : WebViewClient() {
            // Serve only the bundled page; refuse every other request.
            override fun shouldInterceptRequest(view: WebView, request: WebResourceRequest): WebResourceResponse =
                assetLoader.shouldInterceptRequest(request.url)
                    ?: WebResourceResponse("text/plain", "utf-8", 403, "Blocked", emptyMap(), null)

            override fun shouldOverrideUrlLoading(view: WebView, request: WebResourceRequest) = true

            // The blank page loaded during the load screen: the engine is started, so the load screen may end.
            override fun onPageFinished(view: WebView, url: String?) {
                if (view !== web || webWarm || url != "about:blank") return
                webWarm = true
                if (splashMinDone) finishSplash()
            }

            // The page's process stopped (out of memory, or a crash): start the app again, locked.
            override fun onRenderProcessGone(view: WebView, detail: RenderProcessGoneDetail): Boolean {
                if (view !== web || webGone) return true
                webGone = true
                unlocked = false
                root.removeView(web)
                web.destroy()
                recreate()
                return true
            }
        }

        web.webChromeClient = object : WebChromeClient() {
            override fun onShowFileChooser(
                view: WebView, callback: ValueCallback<Array<Uri>>, params: FileChooserParams
            ): Boolean {
                callback.onReceiveValue(null) // the page never gets file access; the app reads the files itself
                if (!unlocked) return true
                pickingFile = true
                try {
                    pickFile.launch(arrayOf("text/*", "application/csv", "application/vnd.ms-excel", "application/pdf",
                        "application/x-ofx", "application/ofx", "application/vnd.intu.qfx", "application/x-qfx", "application/vnd.intu.qbo", "application/x-qbo",
                        "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet", "application/vnd.ms-excel.sheet.macroEnabled.12", "application/qif", "application/x-qif",
                        "application/octet-stream"))
                } catch (e: ActivityNotFoundException) {
                    pickingFile = false
                    toast(s(R.string.file_unreadable))
                }
                return true
            }
        }
    }

    private fun readLimited(input: InputStream): ByteArray {
        val out = ByteArrayOutputStream()
        val buf = ByteArray(8192)
        var total = 0
        while (true) {
            val n = input.read(buf)
            if (n < 0) break
            total += n
            if (total > MAX_FILE_BYTES) throw FileTooLarge()
            out.write(buf, 0, n)
        }
        return out.toByteArray()
    }

    /** What the page may ask of the app. */
    inner class AppUi {
        @JavascriptInterface
        fun setScheme(light: Boolean) = runOnUiThread {
            lightScheme = light
            if (unlocked && !changeFlow) applyBars(light)
        }

        @JavascriptInterface
        fun getLockMethod(): String = lockStore.method ?: BIOMETRIC

        @JavascriptInterface
        fun biometricAvailable(): Boolean = this@MainActivity.biometricAvailable()

        /** Whether the code keypad's digits are shuffled. Kept in plain preferences: the lock screen needs it before
         *  anything is decrypted, and it says nothing about the code. */
        @JavascriptInterface
        fun getShufflePad(): Boolean = uiPrefs.getBoolean("shufflePad", false)

        @JavascriptInterface
        fun setShufflePad(on: Boolean) = runOnUiThread {
            if (unlocked && !changeFlow) { uiPrefs.edit { putBoolean("shufflePad", on) }; ui.shuffle = on }
        }

        /** Confirms the current method, then sets up [method]. */
        @JavascriptInterface
        fun changeLock(method: String) = runOnUiThread { this@MainActivity.changeLock(method) }

        /** Closes the app; leaving it locks it as usual. */
        @JavascriptInterface
        fun exitApp() = runOnUiThread { if (unlocked && !changeFlow) finish() }

        /** A supported language code for the native screens, or "" to follow the phone. */
        @JavascriptInterface
        fun setLanguage(code: String) = runOnUiThread {
            val c = if (code in LANGS) code else ""
            if (uiPrefs.getString("lang", "") != c) { uiPrefs.edit { putString("lang", c) }; refreshLang() }
        }

        /** Shows the chosen logo on the home screen once the app is left. */
        @JavascriptInterface
        fun setLogo(key: String) {
            if (unlocked && key in LOGOS) pendingLogo = key
        }

        /** The phone's languages, most preferred first. */
        @JavascriptInterface
        fun getDeviceLanguages(): String {
            val l = Resources.getSystem().configuration.locales
            return JSONArray((0 until l.size()).map { l[it].toLanguageTag() }).toString()
        }

        /** Opens the system's Save dialog for a file the page made; only the listed types are accepted. */
        @JavascriptInterface
        fun saveFile(name: String, mime: String, b64: String) {
            val bytes = if (mime in EXPORT_TYPES && b64.length <= MAX_EXPORT_B64) {
                try { Base64.decode(b64, Base64.DEFAULT) } catch (e: IllegalArgumentException) { null }
            } else null
            runOnUiThread {
                if (!unlocked || changeFlow) return@runOnUiThread
                if (bytes == null || bytes.isEmpty()) { toast(s(R.string.export_failed)); return@runOnUiThread }
                pendingExport = bytes
                pickingFile = true
                try {
                    saveFile.launch(arrayOf(exportName(name), mime))
                } catch (e: ActivityNotFoundException) {
                    pickingFile = false
                    pendingExport = null
                    toast(s(R.string.export_failed))
                }
            }
        }

        /**
         * Hands a file the page made to another app through the system share sheet; only the listed types are accepted.
         * The file is written to a private cache folder and offered through this app's own FileProvider with read access
         * for the chosen app only; the folder is emptied before each share and when the app starts.
         */
        @JavascriptInterface
        fun shareFile(name: String, mime: String, b64: String) {
            val bytes = if (mime in EXPORT_TYPES && b64.length <= MAX_EXPORT_B64) {
                try { Base64.decode(b64, Base64.DEFAULT) } catch (e: IllegalArgumentException) { null }
            } else null
            runOnUiThread {
                if (!unlocked || changeFlow) return@runOnUiThread
                if (bytes == null || bytes.isEmpty()) { toast(s(R.string.export_failed)); return@runOnUiThread }
                worker.execute {
                    val file = try {
                        val dir = File(cacheDir, SHARE_DIR).apply { deleteRecursively(); mkdirs() }
                        File(dir, exportName(name)).apply { writeBytes(bytes) }
                    } catch (e: Exception) { null }
                    runOnUiThread {
                        if (isDestroyed || !unlocked) return@runOnUiThread
                        if (file == null) { toast(s(R.string.export_failed)); return@runOnUiThread }
                        val uri = FileProvider.getUriForFile(this@MainActivity, "$packageName.share", file)
                        val send = Intent(Intent.ACTION_SEND).setType(mime).putExtra(Intent.EXTRA_STREAM, uri)
                            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                        send.clipData = ClipData.newRawUri(null, uri)
                        pickingFile = true
                        try {
                            shareSheet.launch(Intent.createChooser(send, null))
                        } catch (e: ActivityNotFoundException) {
                            pickingFile = false
                            toast(s(R.string.export_failed))
                        }
                    }
                }
            }
        }

        /** After SecureStore.wipe: clears everything the web view may hold and reloads the page. */
        @JavascriptInterface
        fun clearWebData() = runOnUiThread {
            if (!unlocked) return@runOnUiThread
            this@MainActivity.clearWebData()
            web.reload()
        }
    }

    /** Each logo has its own launcher entry; only the chosen one stays enabled. */
    @Synchronized
    private fun applyLauncherLogo(key: String) {
        val pm = packageManager
        val prefix = MainActivity::class.java.name.substringBeforeLast('.')
        fun entry(k: String) = ComponentName(this, "$prefix.Logo$k")
        fun shown(k: String) = when (pm.getComponentEnabledSetting(entry(k))) {
            PackageManager.COMPONENT_ENABLED_STATE_ENABLED -> true
            PackageManager.COMPONENT_ENABLED_STATE_DEFAULT -> k == LOGOS.first()
            else -> false
        }
        if (LOGOS.all { shown(it) == (it == key) }) return
        pm.setComponentEnabledSetting(entry(key), PackageManager.COMPONENT_ENABLED_STATE_ENABLED, PackageManager.DONT_KILL_APP)
        for (k in LOGOS) if (k != key && shown(k)) {
            pm.setComponentEnabledSetting(entry(k), PackageManager.COMPONENT_ENABLED_STATE_DISABLED, PackageManager.DONT_KILL_APP)
        }
    }

    private fun clearWebData() {
        web.clearCache(true)
        web.clearFormData()
        web.clearHistory()
        WebStorage.getInstance().deleteAllData()
        CookieManager.getInstance().removeAllCookies(null)
        cacheDir.listFiles()?.forEach { it.deleteRecursively() }
    }

    /** Background behind the status and navigation bars, and light or dark bar icons. */
    private fun applyBars(light: Boolean) {
        val bg = if (light) DAY else NIGHT
        root.setBackgroundColor(bg)
        web.setBackgroundColor(bg)
        WindowCompat.getInsetsController(window, window.decorView).apply {
            isAppearanceLightStatusBars = light
            isAppearanceLightNavigationBars = light
        }
    }

    private class FileTooLarge : Exception()

    private fun toast(msg: String) = Toast.makeText(this, msg, Toast.LENGTH_LONG).show()

    private companion object {
        const val PAGE_URL = "https://appassets.androidplatform.net/assets/index.html"
        const val ANDROID_KEYSTORE = "AndroidKeyStore"
        const val AUTH_ALIAS = "unlock_proof_key"
        const val AUTH_TRANSFORM = "AES/GCM/NoPadding"
        const val MAX_FILE_BYTES = 20 * 1024 * 1024
        const val MAX_TOTAL_BYTES = 40L * 1024 * 1024
        const val MAX_FILES = 12
        const val MAX_EXPORT_B64 = 64 * 1024 * 1024
        const val SHARE_DIR = "shared"
        val EXPORT_TYPES = setOf(
            "image/png", "application/pdf", "text/csv",
            "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
            "application/vnd.oasis.opendocument.spreadsheet"
        )
        const val PICKER_GRACE_MS = 2 * 60 * 1000L
        val LANGS = setOf("en", "en-US", "es", "fr", "de", "it", "pt", "nl", "sv", "ar", "hi", "zh", "bn", "ru", "ur", "id", "ja", "mr", "te", "tr", "ta", "vi", "ko", "fa", "sw", "fil", "ms", "th", "gu", "pa", "pl", "uk", "ro", "el", "hu", "cs", "he", "da", "fi", "nb")
        val RTL_LANGS = setOf("ar", "ur", "fa", "he")
        val LOGOS = listOf("A", "B", "C", "D", "AM", "BM", "CM", "DM")
        val NIGHT = "#1A0F1F".toColorInt()
        val ROSE = "#7CC4FF".toColorInt()
        const val SPLASH_MS = 1600L
        const val SPLASH_MAX_MS = 4000L
        val DAY = "#F7F2F9".toColorInt()
    }
}
