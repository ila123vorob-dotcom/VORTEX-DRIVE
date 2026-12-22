# VORTEX DRIVE — Android

This is an Android WebView wrapper for the existing VORTEX DRIVE HTML game.

The original game source remains in `../VORTEX_DRIVE_iOS/HTML_PARTS/`. The Android build workflow concatenates those ordered segments into `app/src/main/assets/index.html` before compiling, so the game is not forked or manually duplicated.

## Build

Run the **Android APK** workflow from the GitHub Actions tab, or push a change to this repository. It builds a debug APK and uploads it as the `VORTEX-DRIVE-APK` artifact.

No signing secrets are needed for the debug APK. For public Play Store distribution, configure a separate release signing key and build a signed Android App Bundle.

## App

- Package: `com.vortexdrive.game`
- Minimum Android: 6.0 (API 23)
- Orientation: landscape
- JavaScript and DOM storage enabled for the game's controls and saved progress.


The APK is built automatically whenever Android project files change.
