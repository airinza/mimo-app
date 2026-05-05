# Keep WebView JavaScript interface methods (no @JavascriptInterface used currently, kept for safety).
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
