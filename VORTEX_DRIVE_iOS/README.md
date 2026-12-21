# VORTEX DRIVE — iOS project

This repository contains a WKWebView-based iOS wrapper for the VORTEX DRIVE HTML game.

## Project layout
- `VORTEX_DRIVE_iOS/VORTEX_DRIVE.xcodeproj` — Xcode project and shared scheme.
- `VORTEX_DRIVE_iOS/VORTEX_DRIVE/` — Swift app wrapper and asset catalog.
- `VORTEX_DRIVE_iOS/HTML_PARTS/` — ordered text segments of the self-contained game HTML. The app bundles this folder and joins the segments in filename order at launch.

The HTML source is split into smaller text files to keep repository writes reliable. Do not rename or reorder the segment files.

## Build
The GitHub Actions workflow is `.github/workflows/ios-build.yml`. It runs on a macOS runner and exports a development-signed IPA as the `VORTEX-DRIVE-IPA` workflow artifact.

Before running the workflow, add these three repository Actions secrets under **Settings → Secrets and variables → Actions**:
- `IOS_CERTIFICATE_P12_BASE64` — Base64-encoded Apple development certificate (.p12).
- `IOS_CERTIFICATE_PASSWORD` — password for that .p12 file.
- `IOS_PROVISIONING_PROFILE_BASE64` — Base64-encoded provisioning profile (.mobileprovision).

Never commit signing files or paste certificate passwords into source files or chat. The workflow expects the profile to match bundle ID `app.ivory2951.coral5096` and the certificate to belong to the same Apple development team.

## Output
After a successful run, open the workflow run in the **Actions** tab and download the `VORTEX-DRIVE-IPA` artifact.
