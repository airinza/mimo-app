# Xiaomi MiMo 100T — Android WebView APK

Lightweight Android WebView wrapper for [https://100t.xiaomimimo.com/](https://100t.xiaomimimo.com/) — the Xiaomi MiMo 100T (Million Trillion Token) creator incentive landing page.

The app embeds the live website inside a single full-screen `WebView` activity. It has zero external dependencies, which keeps the resulting APK small (~2–3 MB) and the source code easy to maintain.

## Features

- Full-screen `WebView` loading the live MiMo 100T site
- JavaScript + DOM storage enabled (required for the page's countdown and apply form)
- Pinch-zoom support
- Hardware **Back** button navigates WebView history (and exits when at the root)
- WebView state preserved across rotations / config changes
- External (non-`http(s)`) URL schemes handed off to the system (mailto:, tel:, etc.)
- HTTPS-only via `networkSecurityConfig` (no cleartext)
- Top-of-screen progress bar while pages load

## Project layout

```
app/
├── build.gradle
├── proguard-rules.pro
└── src/main/
    ├── AndroidManifest.xml
    ├── java/com/mimo100t/app/MainActivity.java
    └── res/
        ├── layout/activity_main.xml
        ├── values/{strings,colors,themes}.xml
        ├── xml/network_security_config.xml
        └── mipmap-*/ic_launcher{,_round}.png
build.gradle
settings.gradle
gradle.properties
```

## Build

Requirements:

- JDK 17
- Android SDK with `platforms;android-34` and `build-tools;34.0.0`

Steps:

```bash
# Point Gradle at your Android SDK
echo "sdk.dir=$ANDROID_HOME" > local.properties

# Debug APK
./gradlew assembleDebug
# -> app/build/outputs/apk/debug/app-debug.apk

# Release APK (signed with debug keystore by default; replace signingConfig in
# app/build.gradle with your own keystore for production releases)
./gradlew assembleRelease
```

## Configuration

To change the URL the app loads, edit the `START_URL` constant near the top of
`app/src/main/java/com/mimo100t/app/MainActivity.java`.

To change the displayed app name, edit `app/src/main/res/values/strings.xml`.

To change the launcher icon, replace the PNG files under `app/src/main/res/mipmap-*/`.

## License

This is a wrapper around a third-party website. Source code is provided as-is for personal use.
