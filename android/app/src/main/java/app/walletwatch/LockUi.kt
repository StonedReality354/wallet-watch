package app.walletwatch

import android.annotation.SuppressLint
import android.content.Context
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.view.Gravity
import android.view.HapticFeedbackConstants
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.FrameLayout
import android.widget.GridLayout
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView
import java.security.SecureRandom
import androidx.core.graphics.toColorInt

/** Native lock screens (message, method chooser, code keypad, pattern grid), drawn into [host]. */
class LockUi(private val ctx: Context, private val host: FrameLayout) {

    /** Context for text, in the language chosen in Settings or the phone's. Set by MainActivity. */
    var tr: Context = ctx

    /** Shuffle the code keypad's digits each time it appears and after a wrong code. Set by MainActivity. */
    var shuffle = false
    private val rng = SecureRandom()
    private fun s(id: Int, vararg a: Any) = tr.getString(id, *a)

    private val dp = ctx.resources.displayMetrics.density
    private fun px(v: Int) = (v * dp).toInt()

    /** Changes whenever the screen is replaced, so late callbacks can tell they belong to an old screen. */
    private var screen = 0

    fun clear() { screen++; host.removeAllViews() }

    /** Re-arranges the current screen for a wide, short window (a phone on its side) or a tall one. */
    private var arrange: ((Boolean) -> Unit)? = null

    private fun page(): LinearLayout {
        clear()
        arrange = null
        val col = LinearLayout(ctx).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setPadding(px(24), px(32), px(24), px(32))
        }
        val scroll = ScrollView(ctx).apply { isFillViewport = true; addView(col, ViewGroup.LayoutParams(-1, -2)) }
        host.addView(scroll, FrameLayout.LayoutParams(-1, -1))
        // Runs again after each rotation or window resize: centred vertically when there is room.
        scroll.addOnLayoutChangeListener { v, l, t, r, b, ol, ot, or, ob ->
            if (r - l != or - ol || b - t != ob - ot) v.post { fit(v, col) }
        }
        return col
    }

    private fun fit(scroll: View, col: LinearLayout) {
        if (scroll.parent == null || scroll.width == 0) return
        val wide = scroll.width > scroll.height && scroll.height < px(480)
        val pad = px(if (wide) 12 else 32)
        col.setPadding(px(24), pad, px(24), pad)
        col.minimumHeight = scroll.height
        arrange?.invoke(wide)
    }

    private fun title(t: String) = TextView(ctx).apply {
        text = t; setTextColor(Color.WHITE); textSize = 24f; gravity = Gravity.CENTER
        typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
    }

    private fun body(t: String) = TextView(ctx).apply {
        text = t; setTextColor(MUTE); textSize = 15f; gravity = Gravity.CENTER
        setLineSpacing(0f, 1.2f)
    }

    private fun rounded(fill: Int, stroke: Int? = null, radius: Int = 14) = GradientDrawable().apply {
        setColor(fill); cornerRadius = radius * dp
        if (stroke != null) setStroke(px(1), stroke)
    }

    fun primaryButton(t: String, onClick: () -> Unit) = Button(ctx).apply {
        text = t; isAllCaps = false; textSize = 16f; setTextColor(NIGHT)
        typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
        background = rounded(ROSE); minHeight = px(52); stateListAnimator = null
        setPadding(px(24), 0, px(24), 0)
        setOnClickListener { onClick() }
    }

    fun linkButton(t: String, onClick: () -> Unit) = Button(ctx).apply {
        text = t; isAllCaps = false; textSize = 15f; setTextColor(ROSE)
        background = null; minHeight = px(48); stateListAnimator = null
        setOnClickListener { onClick() }
    }

    private fun LinearLayout.addGap(h: Int) = addView(View(ctx), LinearLayout.LayoutParams(1, px(h)))
    private fun LinearLayout.addWide(v: View, top: Int = 0) =
        addView(v, LinearLayout.LayoutParams(-1, -2).apply { topMargin = px(top) })

    // ---------- message ----------

    fun showMessage(t: String, b: String, primary: Pair<String, () -> Unit>?, link: Pair<String, () -> Unit>? = null) {
        val p = page()
        p.addView(title(t)); p.addGap(12); p.addView(body(b))
        primary?.let { p.addWide(primaryButton(it.first, it.second), 32) }
        link?.let { p.addWide(linkButton(it.first, it.second), 8) }
    }

    // ---------- chooser ----------

    fun showChooser(
        t: String, b: String, biometricAvailable: Boolean, current: String?,
        onPick: (String) -> Unit, onCancel: (() -> Unit)?
    ) {
        val p = page()
        p.addView(title(t)); p.addGap(10); p.addView(body(b)); p.addGap(24)
        val opts = listOf(
            Triple(LockStore.BIOMETRIC, s(R.string.opt_bio),
                if (biometricAvailable) s(R.string.opt_bio_desc) else s(R.string.opt_bio_off)),
            Triple(LockStore.PIN, s(R.string.opt_code), s(R.string.opt_code_desc)),
            Triple(LockStore.PATTERN, s(R.string.opt_pattern), s(R.string.opt_pattern_desc)),
        )
        for ((id, name, desc) in opts) {
            val enabled = id != LockStore.BIOMETRIC || biometricAvailable
            val card = LinearLayout(ctx).apply {
                orientation = LinearLayout.VERTICAL
                setPadding(px(18), px(14), px(18), px(14))
                background = rounded(PANEL, if (id == current) ROSE else LINE, 16)
                alpha = if (enabled) 1f else 0.45f
                isClickable = enabled; isFocusable = enabled
                contentDescription = "$name. $desc" + if (id == current) ". " + s(R.string.in_use) else ""
                addView(TextView(ctx).apply {
                    text = if (id == current) "$name  ·  " + s(R.string.in_use) else name
                    setTextColor(Color.WHITE); textSize = 17f
                    typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
                })
                addView(TextView(ctx).apply { text = desc; setTextColor(MUTE); textSize = 14f })
                if (enabled) setOnClickListener { onPick(id) }
            }
            p.addWide(card, 10)
        }
        onCancel?.let { p.addWide(linkButton(s(R.string.cancel), it), 16) }
    }

    // ---------- code / pattern entry ----------

    inner class Entry internal constructor(
        private val minLen: Int,
        private val dotsLen: Int,
        private val status: TextView,
        private val dots: TextView?,
        private val pattern: PatternView?,
        private val keys: List<View>,
    ) {
        val code = StringBuilder()
        internal var onFail: (() -> Unit)? = null
        private val shownOn = screen

        /** False once another screen has replaced this one. */
        val isCurrent get() = shownOn == screen

        fun setStatus(msg: String, error: Boolean = false) {
            status.text = msg; status.setTextColor(if (error) ERROR else MUTE)
        }

        /** Set by [fail]: the wrong code or pattern is cleared as soon as new input starts. */
        private var failed = false

        fun clear() { failed = false; code.clear(); refreshDots(); pattern?.reset() }

        internal fun beginInput() { if (failed) clear() }

        fun setEnabled(on: Boolean) {
            keys.forEach { it.isEnabled = on; it.alpha = if (on) 1f else 0.4f }
            pattern?.enabledInput = on
        }

        fun fail(msg: String) {
            setStatus(msg, true)
            pattern?.showError()
            (dots ?: pattern)?.let { v ->
                v.performHapticFeedback(HapticFeedbackConstants.REJECT)
                v.animate().translationX(px(10).toFloat()).setDuration(50).withEndAction {
                    v.animate().translationX(-px(10).toFloat()).setDuration(50).withEndAction {
                        v.animate().translationX(0f).setDuration(50).start()
                    }.start()
                }.start()
            }
            failed = true
            onFail?.invoke()
            host.postDelayed({ if (isCurrent && failed) clear() }, 700)
        }

        @SuppressLint("SetTextI18n") // dots, not words
        internal fun refreshDots() {
            dots?.text = "●".repeat(code.length) + "○".repeat(maxOf(0, dotsLen - code.length))
            dots?.contentDescription = tr.resources.getQuantityString(R.plurals.digits_entered, code.length, code.length)
        }
    }

    fun showEntry(
        method: String, t: String, b: String,
        links: List<Pair<String, () -> Unit>>,
        minLen: Int,
        dotsLen: Int = minLen,
        onSubmit: (String) -> Unit,
    ): Entry {
        val p = page()
        // Text, then the keypad or pattern, then links; on a short wide screen the keypad or pattern moves beside the text.
        val info = LinearLayout(ctx).apply { orientation = LinearLayout.VERTICAL; gravity = Gravity.CENTER_HORIZONTAL }
        val side = LinearLayout(ctx).apply { orientation = LinearLayout.VERTICAL; gravity = Gravity.CENTER_HORIZONTAL }
        val linksBox = LinearLayout(ctx).apply { orientation = LinearLayout.VERTICAL }
        val split = LinearLayout(ctx).apply { gravity = Gravity.CENTER }
        split.addView(info); split.addView(side)
        p.addWide(split)
        info.addWide(title(t)); info.addGap(8)
        info.addWide(body(b))
        val status = body("").apply { minHeight = px(44); gravity = Gravity.CENTER }
        info.addWide(status, 8)

        val entry: Entry
        var pattern: PatternView? = null
        val keys = mutableListOf<View>()
        if (method == LockStore.PATTERN) {
            lateinit var e: Entry
            val pv = PatternView(ctx) { pts ->
                if (pts.size < minLen) e.fail(s(R.string.connect_min)) else onSubmit(pts.joinToString("-"))
            }
            pv.onStart = { e.beginInput() }
            pv.contentDescription = s(R.string.pattern_grid)
            side.addView(pv, LinearLayout.LayoutParams(-1, -2).apply { topMargin = px(8) })
            pattern = pv
            e = Entry(minLen, dotsLen, status, null, pv, emptyList()); entry = e
        } else {
            val dots = TextView(ctx).apply {
                textSize = 26f; setTextColor(ROSE); gravity = Gravity.CENTER; letterSpacing = 0.35f
            }
            info.addWide(dots, 4)
            // a keypad keeps 1 2 3 left to right in every language
            val grid = GridLayout(ctx).apply { columnCount = 3; layoutDirection = View.LAYOUT_DIRECTION_LTR }
            lateinit var e: Entry
            fun key(label: String, desc: String, action: () -> Unit) = Button(ctx).apply {
                text = label; textSize = 24f; isAllCaps = false; setTextColor(Color.WHITE)
                contentDescription = desc
                background = rounded(PANEL, LINE, 40); stateListAnimator = null
                setOnClickListener { performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY); e.beginInput(); action() }
            }
            val labels = listOf("1", "2", "3", "4", "5", "6", "7", "8", "9", "⌫", "0", "OK")
            val digitKeys = mutableListOf<Button>()
            for (l in labels) {
                val k = when (l) {
                    "⌫" -> key(l, s(R.string.key_delete)) { if (e.code.isNotEmpty()) { e.code.setLength(e.code.length - 1); e.refreshDots() } }
                    "OK" -> key(s(R.string.key_ok), s(R.string.key_done)) {
                        if (e.code.length < minLen) e.setStatus(s(R.string.min_digits), true) else onSubmit(e.code.toString())
                    }.apply { textSize = 18f }
                    else -> {
                        // a digit key enters whatever digit it shows, so the keys can be shuffled
                        var self: Button? = null
                        key(l, l) { val d = self?.text ?: return@key; if (e.code.length < 8) { e.code.append(d); e.refreshDots() } }
                            .also { self = it; digitKeys.add(it) }
                    }
                }
                keys.add(k)
                grid.addView(k, GridLayout.LayoutParams().apply {
                    width = px(76); height = px(76); setMargins(px(8), px(8), px(8), px(8))
                })
            }
            side.addView(grid, LinearLayout.LayoutParams(-2, -2).apply { topMargin = px(8) })
            e = Entry(minLen, dotsLen, status, dots, null, keys); entry = e
            val deal = {
                val d = if (shuffle) (0..9).map { it.toString() }.toMutableList().also { it.shuffle(rng) } else labels.filter { it.length == 1 && it[0].isDigit() }
                digitKeys.forEachIndexed { i, b -> b.text = d[i]; b.contentDescription = d[i] }
            }
            deal()
            if (shuffle) e.onFail = deal
            e.refreshDots()
        }
        for ((label, action) in links) linksBox.addWide(linkButton(label, action), 4)
        side.addView(linksBox, LinearLayout.LayoutParams(-1, -2))

        arrange = { wide ->
            split.orientation = if (wide) LinearLayout.HORIZONTAL else LinearLayout.VERTICAL
            info.layoutParams = if (wide) LinearLayout.LayoutParams(0, -2, 1f) else LinearLayout.LayoutParams(-1, -2)
            side.layoutParams = LinearLayout.LayoutParams(if (wide) -2 else -1, -2).apply { if (wide) marginStart = px(32) }
            (linksBox.parent as? ViewGroup)?.removeView(linksBox)
            (if (wide) info else side).addView(linksBox, LinearLayout.LayoutParams(-1, -2))
            val size = px(if (wide) 60 else 76)
            val gap = px(if (wide) 5 else 8)
            for (k in keys) k.layoutParams = (k.layoutParams as GridLayout.LayoutParams).apply {
                width = size; height = size; setMargins(gap, gap, gap, gap)
            }
            pattern?.let {
                it.maxDp = if (wide) 250 else 300
                it.layoutParams = LinearLayout.LayoutParams(if (wide) px(250) else -1, -2).apply { topMargin = px(8) }
            }
        }
        arrange?.invoke(host.width > host.height && host.height < px(480))
        return entry
    }

    companion object {
        val NIGHT = "#1A0F1F".toColorInt()
        val PANEL = "#24162B".toColorInt()
        val LINE = "#3D2B48".toColorInt()
        val MUTE = "#BBA9C8".toColorInt()
        val ROSE = "#7CC4FF".toColorInt()
        val ERROR = "#FF7A85".toColorInt()
    }
}
