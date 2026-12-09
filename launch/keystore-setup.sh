#!/usr/bin/env bash
#
# Creates the ZehnRahh app signing key, once, on your own computer.
#
#   bash launch/keystore-setup.sh
#
# Run it from the repo root. It will not overwrite an existing keystore.
#
# WHY THIS MATTERS: Google Play identifies your app by this key forever. If you
# lose it, you can never publish an update — you would have to start again with
# a new package name and zero installs. Back it up before you do anything else.

set -euo pipefail

KEYSTORE="zehnrahh.keystore"
ALIAS="zehnrahh"

bold() { printf '\033[1m%s\033[0m\n' "$1"; }
warn() { printf '\033[33m%s\033[0m\n' "$1"; }
die()  { printf '\033[31m%s\033[0m\n' "$1" >&2; exit 1; }

# --- checks -----------------------------------------------------------------

[ -f "package.json" ] && grep -q '"name": "zehnrahh"' package.json \
  || die "Run this from the root of the ZehnRahh repo (the folder with package.json)."

command -v keytool >/dev/null 2>&1 \
  || die "keytool not found. Install a JDK (Temurin 21 or Android Studio) and try again."

if [ -f "$KEYSTORE" ]; then
  warn "$KEYSTORE already exists in this folder."
  warn "Not touching it. If you meant to start over, move the old one somewhere safe first."
  exit 1
fi

# --- generate ---------------------------------------------------------------

bold "Creating $KEYSTORE"
echo
echo "You will be asked for a password, then some details about you."
echo "  - Use a strong password and WRITE IT DOWN NOW. It cannot be recovered."
echo "  - First and last name: your name, or the group name."
echo "  - Organisation: your university or department."
echo "  - Two-letter country code: PK"
echo "  - When it asks to confirm, type: yes"
echo "  - When it asks for a key password, press Enter to reuse the same one."
echo

keytool -genkeypair -v \
  -keystore "$KEYSTORE" \
  -alias "$ALIAS" \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000

[ -f "$KEYSTORE" ] || die "Something went wrong — $KEYSTORE was not created."

echo
bold "Done. $KEYSTORE created."

# --- base64 for the GitHub secret -------------------------------------------

if base64 --help 2>&1 | grep -q -- "-w"; then
  B64=$(base64 -w0 "$KEYSTORE")        # GNU / Linux
else
  B64=$(base64 < "$KEYSTORE" | tr -d '\n')   # BSD / macOS
fi

OUT="keystore-base64.txt"
printf '%s' "$B64" > "$OUT"
chmod 600 "$OUT" 2>/dev/null || true

echo
bold "Next: add four secrets on GitHub"
echo
echo "  Repo -> Settings -> Secrets and variables -> Actions -> New repository secret"
echo
echo "    ZEHNRAHH_KEYSTORE_BASE64     the contents of $OUT (paste the whole line)"
echo "    ZEHNRAHH_KEYSTORE_PASSWORD   the password you just chose"
echo "    ZEHNRAHH_KEY_ALIAS           zehnrahh"
echo "    ZEHNRAHH_KEY_PASSWORD        the same password, unless you set a different one"
echo
echo "Then: Actions -> Android build -> Run workflow."
echo "When it finishes, download the 'zehnrahh-release' artifact. The .aab inside is"
echo "what you upload to Play."

# --- backup checklist --------------------------------------------------------

cat <<'CHECKLIST'

------------------------------------------------------------------------------
BACK IT UP NOW, BEFORE YOU CARRY ON

Copy zehnrahh.keystore AND the password to three separate places, for example:

  [ ] Google Drive or Dropbox (a private folder)
  [ ] Emailed to yourself, with the password in a different email
  [ ] A USB stick or a second computer

If someone else in the group may need to publish an update one day, make sure
at least one other person has a copy too.

Both of these files are already in .gitignore and must never be committed:
  zehnrahh.keystore
  keystore-base64.txt

Delete keystore-base64.txt once the GitHub secret is saved.
------------------------------------------------------------------------------
CHECKLIST
