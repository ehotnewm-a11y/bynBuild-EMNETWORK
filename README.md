# EM Network

Flutter source project for the EM Network Android application.

## Build

Push this repository to GitHub. The workflow at `.github/workflows/build.yml` runs on every push or manually through **Actions → Build EM Network APK → Run workflow**. Download the `EM-Network-APK` artifact.

The workflow generates the Android platform project with `flutter create --platforms=android .`, copies the native Kotlin bridge and manifest, builds a release APK, signs it, verifies the signature, and uploads `EM Network.apk`.

## Application identity

- Display name: EM Network
- Developer: م/عماد الدحاحي
- Android application ID: `com.basheer.phoneinfo` (preserved from the supplied APK)
- WhatsApp: https://wa.me/967775771551
- Minimum Android version: determined by the generated Flutter Android template (Flutter currently requires Android API 21+; the requested support window starts at Android 11).

## Radio Info behavior and compatibility

The native bridge tries the two known Android system components in order:

1. `com.android.phone/com.android.phone.settings.RadioInfo`
2. `com.android.settings/com.android.settings.RadioInfo`

Android vendors and releases may hide, rename, or restrict these internal activities. A successful build or installation does not guarantee that the system activity is exported or launchable. When neither component can be opened, the app displays an explanatory error. No privileged permissions are requested.

Android 11–17 are target compatibility goals, not a claim of device certification. Test each release on physical devices/emulators and record the exact OS build and device before declaring it verified. Android 17 support must be confirmed against a released SDK/runtime when available.

## Signing note

For convenience, GitHub Actions creates a temporary signing key on each workflow run. The resulting APK is signed and installable, but a new run uses a different key, so it cannot update an installation signed by a previous run. For stable in-place updates, replace the temporary key step with a persistent keystore stored as encrypted GitHub Actions secrets.
