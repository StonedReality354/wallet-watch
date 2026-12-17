package app.walletwatch

import android.annotation.SuppressLint
import android.content.Context
import android.graphics.Canvas
import android.graphics.Paint
import android.view.HapticFeedbackConstants
import android.view.MotionEvent
import android.view.View
import androidx.core.graphics.toColorInt
import kotlin.math.hypot
import kotlin.math.min

/** A 3×3 dot grid. Drag through the dots; [onDone] gets the dot indices (0–8) on release. */
@SuppressLint("ViewConstructor")
class PatternView(context: Context, private val onDone: (List<Int>) -> Unit) : View(context) {

    private val dp = resources.displayMetrics.density
    private val selected = mutableListOf<Int>()
    private var fingerX = 0f
    private var fingerY = 0f
    private var tracking = false
    private var error = false
    var enabledInput = true

    /** Called when a new pattern starts, before the grid is cleared for it. */
    var onStart: (() -> Unit)? = null

    private val dotPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = "#8F7AA8".toColorInt() }
    private val onPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = ROSE }
    private val linePaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        color = ROSE; strokeWidth = 5 * dp; strokeCap = Paint.Cap.ROUND; alpha = 200
    }

    fun reset() { selected.clear(); error = false; tracking = false; invalidate() }
    fun showError() { error = true; invalidate() }

    /** Largest side of the grid, in dp. */
    var maxDp = 300
        set(v) { if (field != v) { field = v; requestLayout() } }

    override fun onMeasure(widthMeasureSpec: Int, heightMeasureSpec: Int) {
        val max = (maxDp * dp).toInt()
        val w = min(MeasureSpec.getSize(widthMeasureSpec), max)
        setMeasuredDimension(w, w)
    }

    private fun cell() = width / 3f
    private fun cx(i: Int) = (i % 3 + 0.5f) * cell()
    private fun cy(i: Int) = (i / 3 + 0.5f) * cell()

    private fun hit(x: Float, y: Float): Int {
        val r = cell() * 0.32f
        for (i in 0..8) if (hypot(x - cx(i), y - cy(i)) < r) return i
        return -1
    }

    private fun add(i: Int) {
        if (i < 0 || i in selected) return
        // Passing straight over an unused middle dot picks it up too, as on Android's own lock.
        selected.lastOrNull()?.let { last ->
            val mid = (last + i) / 2
            val r1 = last / 3; val c1 = last % 3; val r2 = i / 3; val c2 = i % 3
            if ((r1 + r2) % 2 == 0 && (c1 + c2) % 2 == 0 && mid !in selected) selected.add(mid)
        }
        selected.add(i)
        performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY)
    }

    @SuppressLint("ClickableViewAccessibility")
    override fun onTouchEvent(e: MotionEvent): Boolean {
        if (!enabledInput) return false
        when (e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                onStart?.invoke(); reset(); tracking = true
                parent?.requestDisallowInterceptTouchEvent(true)
                fingerX = e.x; fingerY = e.y; add(hit(e.x, e.y))
            }
            MotionEvent.ACTION_MOVE -> {
                if (!tracking) return true
                fingerX = e.x; fingerY = e.y; add(hit(e.x, e.y))
            }
            MotionEvent.ACTION_UP -> {
                if (!tracking) return true
                tracking = false
                if (selected.isNotEmpty()) onDone(selected.toList())
            }
            MotionEvent.ACTION_CANCEL -> reset()
        }
        invalidate()
        return true
    }

    override fun onDraw(canvas: Canvas) {
        val c = if (error) ERROR else ROSE
        onPaint.color = c; linePaint.color = c; linePaint.alpha = 200
        for (k in 1 until selected.size) {
            val a = selected[k - 1]; val b = selected[k]
            canvas.drawLine(cx(a), cy(a), cx(b), cy(b), linePaint)
        }
        if (tracking && selected.isNotEmpty()) {
            val l = selected.last()
            canvas.drawLine(cx(l), cy(l), fingerX, fingerY, linePaint)
        }
        for (i in 0..8) {
            if (i in selected) {
                canvas.drawCircle(cx(i), cy(i), 14 * dp, onPaint.apply { alpha = 60 })
                canvas.drawCircle(cx(i), cy(i), 8 * dp, onPaint.apply { alpha = 255 })
            } else {
                canvas.drawCircle(cx(i), cy(i), 6 * dp, dotPaint)
            }
        }
    }

    private companion object {
        val ROSE = "#7CC4FF".toColorInt()
        val ERROR = "#FF5A5F".toColorInt()
    }
}
