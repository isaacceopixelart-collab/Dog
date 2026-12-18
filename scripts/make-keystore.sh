#!/usr/bin/env bash
# Run this ONCE on your own computer (needs Java's keytool). Never commit the output.
set -e
keytool -genkeypair -v -keystore bzz-release.keystore -alias bzz \
  -keyalg RSA -keysize 2048 -validity 10000
base64 -w0 bzz-release.keystore > keystore.base64.txt 2>/dev/null || base64 -i bzz-release.keystore | tr -d '\n' > keystore.base64.txt
echo
echo "Done. Add these 4 GitHub secrets (Settings > Secrets and variables > Actions):"
echo "  KEYSTORE_BASE64   = contents of keystore.base64.txt"
echo "  KEYSTORE_PASSWORD = the keystore password you typed"
echo "  KEY_ALIAS         = bzz"
echo "  KEY_PASSWORD      = the key password you typed (same as keystore password if you pressed Enter)"
echo "Back up bzz-release.keystore somewhere safe. If you lose it you cannot update the app."
