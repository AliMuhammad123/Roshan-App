# Play Console — every field, in the order the Console asks

Copy-paste sheet. `docs/04-play-store-listing.md` explains the reasoning; this is
just the answers. Work top to bottom and tick as you go.

**The one rule:** never type *treats*, *improves*, *rehabilitation*, *recovery*,
*therapy* or *cures* as something the app does to the user. The app offers
*cognitive practice activities*. That phrasing is deliberate and it is what keeps
this out of the medical-device category.

---

## Create app

| Field | Answer |
|---|---|
| App name | `ZehnRahh — Daily Activities` *(27 chars; Play's limit is 30)* |
| Default language | English (United Kingdom) — or English (United States) |
| App or game | **App** |
| Free or paid | **Free** (cannot be changed to paid later) |
| Declarations | Tick both (developer programme policies, US export laws) |

---

## Store listing → Main store listing

**App name** (30 char max)

```
ZehnRahh — Daily Activities
```

**Short description** (80 char max)

```
Everyday activities that practise routine, shopping, routes and home safety.
```

**Full description** (4000 char max)

```
ZehnRahh offers four simple, familiar activities that give your thinking skills a gentle
daily workout — built around ordinary life at home rather than abstract puzzles.

Designed with occupational therapy students for a Pakistani setting, the activities use
everyday things: a morning routine with chai and paratha, a shopping trip to the bazaar
with a fixed budget in rupees, a walk through the neighbourhood, and a check around the
house for things left out of place.

FOUR ACTIVITIES

Aaj Ka Din — Put the steps of an ordinary day back in the right order, from waking up
to dinner, and match them to the time you would normally do them.

Bazaar Challenge — Shop for what the house needs while staying inside your budget.
Read the prices, add them up, and work out your change.

Rasta Yaad Rakho — Study a route through the neighbourhood, then walk it again from
memory, stop by stop.

Find the Mistake — Scan a room and spot the things that are out of place or unsafe,
from an iron left switched on to a loose wire across the floor.

THREE LEVELS EACH

Every activity has three levels. Later levels add more steps, more to remember and more
to plan, never smaller text or faster timing.

BUILT TO BE EASY TO USE

• Large text, with a one-tap switch to make it larger still
• Large buttons and generous spacing
• Tap to choose — no dragging, no swiping, no fiddly gestures
• No countdown timers and no time pressure of any kind
• Gentle feedback that shows you what to look at again rather than just marking
  you wrong
• Hints whenever you want one
• A built-in guide explaining how everything works, with notes for carers
• Works completely offline, with no account and no sign-up

PRIVACY

ZehnRahh collects nothing. There are no accounts, no adverts, no trackers and no internet
connection required. Your session stays on your device.

PLEASE NOTE

ZehnRahh offers cognitive practice activities for general wellbeing. It does not diagnose,
treat or cure any condition, and it is not a substitute for assessment and treatment by
a qualified occupational therapist or doctor. Always follow the advice of your own
healthcare professional.
```

**Graphics** — all in `store/`

| Slot | File |
|---|---|
| App icon | `store/icon-512.png` |
| Feature graphic | `store/feature-graphic-1024x500.png` |
| Phone screenshots | `store/screenshots/1-…9-*.png`, uploaded in number order |

Nine screenshots, 1080×2160. Do not reorder them — 1 and 2 are what most people
see in search results.

**App category**

| Field | Answer |
|---|---|
| App category | Health & Fitness *(or Education — either is defensible; Health & Fitness matches the Health declaration)* |
| Tags | Leave empty or pick neutral ones. Avoid anything clinical. |

**Contact details** — your email. Phone and website are optional; a website is
only worth adding if the group wants one.

---

## App content

Work through every card. Play will not let you publish with any left red.

**Privacy policy**

```
https://alimuhammad123.github.io/Roshan-App/privacy/
```

Check it loads in a private browser window first.

**App access** — *All functionality is available without special access.*
Say this explicitly; reviewers flag apps that leave it blank.

**Ads** — *No, my app does not contain ads.*

**Content rating** — fill in the questionnaire honestly. Everything is "No":
no violence, no sexual content, no profanity, no gambling, no user-to-user
interaction, no location sharing, no personal information collected.
Expected result: Everyone / PEGI 3.

**Target audience and content**

| Field | Answer |
|---|---|
| Target age groups | **18 and over** only |
| Appeal to children | No |

**Data safety** — the short version is *nothing*.

| Question | Answer |
|---|---|
| Does your app collect or share any required user data types? | **No** |
| Is all user data encrypted in transit? | N/A — no data leaves the device |
| Do you provide a way to request data deletion? | N/A — no data is collected |

**Health apps** — this declaration is **required** and skipping it holds the review.

| Question | Answer |
|---|---|
| Is this a health app? | Yes — general wellbeing |
| Medical device? | **No** |
| Provides diagnosis or treatment? | **No** |
| Handles health records? | **No** |
| Conducts clinical trials or research on users? | **No** |

**Government apps** — No.

**Financial features** — None.

---

## Release → Closed testing

**Track name:** `Closed testing` (the default is fine)

**Release name:** `1.0.0 (1)`

**App bundle:** `app-release.aab` from the `zehnrahh-release` artifact

**Release notes** (`<en-GB>` or whichever language you chose):

```
First release.

Four everyday activities — a daily routine, a shopping trip, a neighbourhood
route and a home safety check — each with three levels.

• Large text with a one-tap bigger-text switch
• Tap to choose, no dragging
• No timers and no time pressure
• Hints whenever you want them
• A built-in guide, including notes for carers
• Works fully offline, no account needed
```

Keep release notes under 500 characters per language.

---

## After the closed test

Dashboard → **Apply for production access**. You will be asked how you ran the
test and what you learned. A truthful answer is fine, for example:

```
ZehnRahh was tested by 16 testers over 14 days, including the project group,
family members and occupational therapy students at our university. Testers
used all four activities across all three difficulty levels on a range of
Android phones.

Feedback led us to confirm that the large-text mode and the tap-only
interaction worked well for older testers, and that the built-in guide
answered the questions new users asked most often. No crashes were reported.
```

Edit that to match what actually happened — do not submit it as written if it
is not true.

---

## For every future update

1. Bump `versionCode` by 1 and `versionName` in `android/app/build.gradle`
2. Push, let the workflow build, download the new `.aab`
3. Upload to Production with new release notes

`versionCode` can never go down and can never be reused.
