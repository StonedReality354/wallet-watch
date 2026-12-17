# Wallet Watch — Android app

Wallet Watch as a private, offline Android app. It runs on Android 11 or newer and targets Android 16 (API 36).

## Security

| Protection | How |
|---|---|
| No network at all | The app does not request the `INTERNET` permission, so Android blocks every connection. The page also has a Content Security Policy that blocks requests. |
| Locked on open | The app opens with fingerprint or face, the phone's screen lock, or its own code or pattern. It locks again as soon as you leave it. |
| Encrypted data | Imported transactions are encrypted with AES-256-GCM. The key is kept in the Android Keystore (hardware-backed on most phones) and works only while the phone is unlocked. Nothing is kept in plain browser storage. |
| Code and pattern | Never stored. Only a keyed hash is kept, and its key can't leave the phone's Keystore. Repeated wrong tries bring waits of up to about 32 minutes, timed so that changing the phone's clock doesn't shorten them. |
| Hidden from screenshots | `FLAG_SECURE` blocks screenshots and screen recording, and blanks the app in the recent-apps view. |
| No backups | Cloud backup and phone-to-phone transfer are turned off, so the data can't leave in a backup. |
| Locked-down web view | Only the bundled page can load. Navigation to other pages, file access and content access are blocked. Picked files are read by the app's own code and passed to the page. Web debugging is turned off in release builds. Release builds are shrunk with R8. |

## Build and install

1. Install [Android Studio](https://developer.android.com/studio).
2. **File → Open**, then choose this `android` folder. Wait for Gradle sync to finish.
3. Plug in your phone with USB debugging on (Settings → About phone → tap Build number 7 times, then Developer options → USB debugging).
4. Press **Run ▶**.

Command-line builds put the APKs in `app/build/outputs/apk/`, named `Wallet-Watch-v<version>-<build type>.apk`. The version is set at the top of `app/build.gradle.kts`.

For an APK to keep: **Build → Generate Signed App Bundle / APK → APK**, create a keystore, and choose **release**. Keep the keystore file and its password safe. You need them to install updates over the top without losing data.

## Changing the dashboard

Edit `../index.html`, then run:

```powershell
powershell -ExecutionPolicy Bypass -File sync-web.ps1
```

This builds the page, copies it into `app/src/main/assets/`, removes the web fonts and adds the security policy.
