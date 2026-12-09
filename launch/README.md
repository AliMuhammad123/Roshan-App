# Launch pack

Everything still standing between the repo and a live Play Store listing, in
order. `RELEASE.md` is the short version; these are the working files.

| File | What it's for |
|---|---|
| `keystore-setup.ps1` | Creates the signing key — **Windows** |
| `keystore-setup.sh` | Same thing for macOS or Linux |
| `play-console.md` | Every Console field, in the order it asks, copy-paste ready |
| `testers.md` | Recruitment messages, tester tracker, feedback questions |

## Order of work

**1. Put a real email in the privacy policy** · ✅ done

Contact address is Rahimramzan33@gmail.com, live in `privacy/index.html`.

**2. Turn on GitHub Pages** · 5 minutes

Settings → Pages → Deploy from a branch → `main` → `/` (root) → Save.
Then open `https://alimuhammad123.github.io/Roshan-App/privacy/` in a private
window. If it loads logged out, that's the URL Play needs.

**3. Create the signing key** · 10 minutes · *only you can do this*

Windows, from the repo root in PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File launch\keystore-setup.ps1
```

macOS or Linux:

```bash
bash launch/keystore-setup.sh
```

The script finds `keytool` even if it is only bundled inside Android Studio. If
you would rather not use the command line at all, Android Studio does the same
job: **Build → Generate Signed App Bundle / APK → Android App Bundle → Create
new…**, saving as `zehnrahh.keystore` with key alias `zehnrahh`.

Back it up in three places before you carry on. Lose this file and the app can
never be updated.

**4. Add four GitHub secrets and build** · 10 minutes

The script prints exactly what to paste. Then Actions → Android build → Run
workflow → download the `zehnrahh-release` artifact. The `.aab` inside goes to Play.

**5. Fill in the Console** · about an hour

Work through `play-console.md` top to bottom. Every card under App content has to
go green before Play will let you publish.

**6. Start the closed test** · do this the same day

Upload the AAB, add 15–18 testers, send the opt-in link. `testers.md` has the
messages. **This is the 14-day clock — nothing else can start it, so get it
running before you polish anything.**

**7. Apply for production** · after day 14

Dashboard → Apply for production access. Review takes 1–7 days.

## Time to live

Roughly three weeks from today, almost all of it waiting. The work itself is
about two hours.

If the university registers an **organization** developer account with a D-U-N-S
number, step 6's 14-day requirement disappears entirely. One email to the
department is worth sending before you start.

## Meanwhile

The debug APK from Actions → Android build → `zehnrahh-debug-apk` installs on any
phone with no account and no waiting. That's what to use for any demo, viva or
presentation happening before the listing goes live.
