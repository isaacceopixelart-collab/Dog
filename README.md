# Bzz Off! Dog Rescue
Package: `com.velcore.bzz` · Capacitor 6 + Matter.js + AdMob (portrait only)

## Build
1. Create a GitHub repo and push this folder to `main`.
2. Create your signing key once: `./scripts/make-keystore.sh`
3. In the repo go to **Settings > Secrets and variables > Actions** and add:
   `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`
4. Push (or run the workflow manually). Download **bzz-off-android** from the run's Artifacts: signed `.apk` for testing and `.aab` for Google Play.
Without the secrets the workflow still builds an unsigned debug APK.

## Ads
Real IDs are in `src/index.html` (`ADS`) and the AdMob app ID is injected into the manifest by the workflow.
Put your device's hashed ID (from `adb logcat`, "Use RequestConfiguration.Builder().setTestDeviceIds") in `TEST_DEVICES`, and never tap your own live ads.
Edit gameplay in `src/index.html`; open it in a browser to preview (ads are simulated there).
