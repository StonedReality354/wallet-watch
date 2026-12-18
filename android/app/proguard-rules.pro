# Keep the methods the dashboard page calls through window.SecureStore and window.AppUi
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}

# Release builds write nothing to the system log, including from libraries
-assumenosideeffects class android.util.Log {
    public static int v(...);
    public static int d(...);
    public static int i(...);
    public static int w(...);
    public static int e(...);
    public static int wtf(...);
    public static int println(...);
    public static boolean isLoggable(java.lang.String, int) return false;
}
