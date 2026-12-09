<#
  Creates the ZehnRahh app signing key, once, on your own computer. Windows version.

    powershell -ExecutionPolicy Bypass -File launch\keystore-setup.ps1

  Run it from the repo root. It will not overwrite an existing keystore.

  WHY THIS MATTERS: Google Play identifies your app by this key forever. If you
  lose it you can never publish an update — you would have to start again with a
  new package name and zero installs. Back it up before you do anything else.
#>

$ErrorActionPreference = 'Stop'

$Keystore = 'zehnrahh.keystore'
$Alias    = 'zehnrahh'

function Die($m) { Write-Host $m -ForegroundColor Red; exit 1 }

# --- checks -----------------------------------------------------------------

if (-not (Test-Path 'package.json') -or
    -not (Select-String -Path 'package.json' -Pattern '"name": "zehnrahh"' -Quiet)) {
  Die 'Run this from the root of the ZehnRahh repo (the folder with package.json).'
}

if (Test-Path $Keystore) {
  Write-Host "$Keystore already exists in this folder." -ForegroundColor Yellow
  Write-Host 'Not touching it. If you meant to start over, move the old one somewhere safe first.' -ForegroundColor Yellow
  exit 1
}

# keytool ships with any JDK. Android Studio bundles one, so look there too.
$keytool = (Get-Command keytool -ErrorAction SilentlyContinue).Source

if (-not $keytool) {
  $candidates = @(
    "$env:JAVA_HOME\bin\keytool.exe",
    "$env:ProgramFiles\Android\Android Studio\jbr\bin\keytool.exe",
    "$env:ProgramFiles\Android\Android Studio\jre\bin\keytool.exe",
    "${env:ProgramFiles(x86)}\Android\Android Studio\jbr\bin\keytool.exe",
    "$env:LOCALAPPDATA\Programs\Android Studio\jbr\bin\keytool.exe",
    "$env:LOCALAPPDATA\Programs\Android Studio\jre\bin\keytool.exe"
  )
  foreach ($c in $candidates) {
    if ($c -and (Test-Path $c)) { $keytool = $c; break }
  }
}

if (-not $keytool) {
  Write-Host 'keytool not found.' -ForegroundColor Red
  Write-Host ''
  Write-Host 'It comes with any JDK. Easiest options:'
  Write-Host '  - If you have Android Studio, use its built-in dialog instead:'
  Write-Host '    Build > Generate Signed App Bundle / APK > Android App Bundle >'
  Write-Host '    Create new... That produces the same thing with no command line.'
  Write-Host '  - Or install Temurin JDK 21 from adoptium.net, reopen PowerShell,'
  Write-Host '    and run this script again.'
  exit 1
}

Write-Host "Using keytool at: $keytool" -ForegroundColor DarkGray

# --- generate ---------------------------------------------------------------

Write-Host ''
Write-Host "Creating $Keystore" -ForegroundColor Cyan
Write-Host ''
Write-Host 'You will be asked for a password, then some details about you.'
Write-Host '  - Use a strong password and WRITE IT DOWN NOW. It cannot be recovered.'
Write-Host '  - First and last name: your name, or the group name.'
Write-Host '  - Organisation: your university or department.'
Write-Host '  - Two-letter country code: PK'
Write-Host '  - When it asks to confirm, type: yes'
Write-Host '  - When it asks for a key password, press Enter to reuse the same one.'
Write-Host ''

& $keytool -genkeypair -v `
  -keystore $Keystore `
  -alias $Alias `
  -keyalg RSA `
  -keysize 2048 `
  -validity 10000

if (-not (Test-Path $Keystore)) { Die "Something went wrong - $Keystore was not created." }

Write-Host ''
Write-Host "Done. $Keystore created." -ForegroundColor Green

# --- base64 for the GitHub secret -------------------------------------------

$Out = 'keystore-base64.txt'
$bytes = [IO.File]::ReadAllBytes((Resolve-Path $Keystore))
[IO.File]::WriteAllText(
  (Join-Path (Get-Location) $Out),
  [Convert]::ToBase64String($bytes)
)

Write-Host ''
Write-Host 'Next: add four secrets on GitHub' -ForegroundColor Cyan
Write-Host ''
Write-Host '  Repo > Settings > Secrets and variables > Actions > New repository secret'
Write-Host ''
Write-Host "    ZEHNRAHH_KEYSTORE_BASE64     the contents of $Out (paste the whole line)"
Write-Host '    ZEHNRAHH_KEYSTORE_PASSWORD   the password you just chose'
Write-Host '    ZEHNRAHH_KEY_ALIAS           zehnrahh'
Write-Host '    ZEHNRAHH_KEY_PASSWORD        the same password, unless you set a different one'
Write-Host ''
Write-Host 'Then: Actions > Android build > Run workflow.'
Write-Host "When it finishes, download the 'zehnrahh-release' artifact. The .aab inside is"
Write-Host 'what you upload to Play.'

@'

------------------------------------------------------------------------------
BACK IT UP NOW, BEFORE YOU CARRY ON

Copy zehnrahh.keystore AND the password to three separate places, for example:

  [ ] Google Drive or OneDrive (a private folder)
  [ ] Emailed to yourself, with the password in a different email
  [ ] A USB stick or a second computer

If someone else in the group may need to publish an update one day, make sure
at least one other person has a copy too.

Both of these files are already in .gitignore and must never be committed:
  zehnrahh.keystore
  keystore-base64.txt

Delete keystore-base64.txt once the GitHub secret is saved.
------------------------------------------------------------------------------
'@ | Write-Host
