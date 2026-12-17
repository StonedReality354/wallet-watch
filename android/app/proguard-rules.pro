# Keep the methods the dashboard page calls through window.SecureStore and window.AppUi
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
