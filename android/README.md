# Wallet Watch — Android app

Wallet Watch as a private, offline Android app. It runs on Android 11 or newer and targets Android 17 (API 37).

## Security

| Protection | How |
|---|---|
| No network at all | The app does not request the `INTERNET` permission, so Android blocks every connection. The page also has a Content Security Policy that blocks requests. |
| Locked on open | The app opens with fingerprint or face, the phone's screen lock, or its own code or pattern. It locks again as soon as you leave it. |
| Encrypted data | Imported transactions are encrypted with AES-256-GCM. The key is kept in the Android Keystore (hardware-backed on most phones) and works only while the phone is unlocked. Nothing is kept in plain browser storage. |
| Code and pattern | Never stored. The code or pattern itself, with a key that can't leave the phone's Keystore, unlocks the data key, through deliberately slow key stretching (about 0.7 seconds a try). The code keypad can shuffle its digits each time it appears (Settings → App lock). Repeated wrong tries bring waits of up to about 32 minutes, timed so that changing the phone's clock doesn't shorten them. |
| Hidden from screenshots | `FLAG_SECURE` blocks screenshots and screen recording, and blanks the app in the recent-apps view. |
| No backups | Cloud backup and phone-to-phone transfer are turned off, so the data can't leave in a backup. |
| Locked-down web view | Only the bundled page can load. Navigation to other pages, file access and content access are blocked. Picked files are read by the app's own code and passed to the page. Web debugging is turned off in release builds. Release builds are shrunk with R8, which also removes every call that writes to the system log, including those inside libraries. |
| Sharing files | Only when you tap Share to an app. The file is written to a private cache folder and offered through the app's own FileProvider, with read access for the app you pick only. The folder is emptied before each share and when the app starts. The app stays unlocked while the share list is open, for up to two minutes, like the file picker. |

## Build and install

1. Install [Android Studio](https://developer.android.com/studio).
2. **File → Open**, then choose this `android` folder. Wait for Gradle sync to finish.
3. Plug in your phone with USB debugging on (Settings → About phone → tap Build number 7 times, then Developer options → USB debugging).
4. Press **Run ▶**.

Command-line builds use the Gradle wrapper (`gradlew.bat assembleRelease`), pinned to Gradle 9.9.4 and checked by SHA-256, and put the APKs in `app/build/outputs/apk/`, named `Wallet-Watch-v<version>-<build type>.apk`. The version is set in `../version.properties`.

Release builds are signed with the key in `~/.wallet-watch-signing` (`signing.properties` and the keystore it names), kept outside the project so it is never committed. Without that folder the release APK comes out unsigned. Every update must be signed with the same key, or Android refuses to install it over the old one, so keep a backup of the folder somewhere safe.

`../tools/github-release.ps1` checks the release APK's version and that it is signed with that key, keeps a copy in `../releases/`, and with `-Publish` uploads it as a GitHub release.

## Changing the dashboard

Edit `../index.html`, then run:

```powershell
powershell -ExecutionPolicy Bypass -File sync-web.ps1
```

This builds the page, copies it into `app/src/main/assets/`, removes the web fonts and adds the security policy.
