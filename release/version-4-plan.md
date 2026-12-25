# Version 4 plan (1.0.0+4)

Collected from our own testing and tester feedback during the closed test.
Status: built in version 1.0.0+4 (items 1–6 plus Send feedback details and
the privacy policy without a date). Item 7 stays open for the next update.

## 1. Health score waits for a checkup
- Before the first full checkup, show the grey ring with "–" instead of a
  number. Never show 0 (looks like a broken phone) or 100 (looks guessed).
- Message under it: "Run a full checkup to get your health score.", with
  the Run checkup button. Tapping the ring also opens the checkup.
- After the first checkup the real score appears and updates as now.
- Update the score explanation sheet ("The score combines what your phone
  reports right now…") to say it includes the latest checkup. English and
  Bangla.

## 2. Tools page: icons in one line
- Cause: each tile centres its icon and name vertically, so a two-line name
  pushes its icon up. Worse in Bangla.
- Fix: pin the icon at the top of every tile, name below it
  (lib/features/tools/tools_screen.dart, ToolTile).

## 3. Faster first screen after the app was closed by Android
- Seen: after a few hours, opening the app shows "–" on every tile for
  1–3 s. Worse on phones that close apps aggressively (POCO / MIUI).
- Cause: Android restarts the app from zero (normal), and the four first
  readings (identity, battery, storage, security) and the live readings
  share one queue, so CPU, memory and temperature wait behind them.
- Fix: measure each step first. Then load live readings first, on their
  own queue, and show a soft loading shimmer instead of "–".

## 4. Internet speed meter easy to find in Tools (tester feedback)
- Today it is a switch inside Tools → Alerts & Live status, so people
  don't find it.
- Add its own tile at the top of the Monitor section: Internet speed meter,
  Floating monitor (FPS), Monitor, Alerts & Live status, Widgets.
- The tile opens a small page with an on/off switch and a preview; it uses
  the same setting as the switch in Live status, so both stay in step.

## 5. Show the speed meter and FPS monitor in the first-run guide (tester feedback)
- Change the "Stay ahead of your battery" page into one about live tools:
  internet speed in the status bar, floating FPS monitor, battery alerts.
- Quick switch for the speed meter right on that page. The floating monitor
  needs the "Display over other apps" permission, so offer a button that
  opens its setup instead of asking for the permission during the guide.
- Keep the guide the same length (no extra page).

## 6. "First set up" date earlier than the manufactured date (tester report)
- Seen on a Galaxy S21 Ultra (SM-G998U, One UI 7): Manufactured Oct 28, 2021
  but First set up Dec 31, 2019, which is impossible.
- Cause: "First set up" comes from the install time of the phone's built-in
  apps. Some firmware stamps them with a placeholder date (here around
  1 Jan 2020) instead of the real first boot. We already ignore the old 2009
  placeholder, but not this one, and three apps share it so it passes the
  "three apps agree" rule (SystemProbe.setupTimeMs, SysParsers.setupTime).
- Fix:
  - Ignore install times before the manufactured date when the phone
    reports one (Samsung does).
  - Never show a set-up date earlier than the manufactured date; hide the
    row instead of showing a wrong date. Same rule in Used phone check.
  - Add a test with this phone's numbers.

## 7. More tester feedback
- Add anything testers report before we start.

## Also in version 4
- Send feedback (Settings) now fills in the phone model, Android version and
  app version; the user sees and edits the email before sending.
- Charging sessions empty screen: says charges are recorded automatically
  (no switch needed) and offers Open app settings, with a hint to set
  Battery to Unrestricted for phones that stop background work.
- Privacy policy (website and in-app): no effective date; mentions what
  Send feedback includes.
- Speed meter tile opens the live Network page, whose switch sits under the
  live chart. The first-run guide's floating monitor row opens its setup.

## Release notes (Play Console)
<en-US>
The health score now appears after your first full checkup. The internet speed meter and floating FPS monitor are easier to find in Tools and in the first-run guide. Faster start, aligned Tools icons, a fix for impossible set-up dates on some phones, and Send feedback now includes your phone details.
</en-US>

## When we build it
- pubspec version 1.0.0+4; run flutter analyze and flutter test.
- Upload to Closed testing → alpha, release name "4 (1.0.0)".
- Release notes list the changes above in one or two short lines.

## Version 5 (1.0.0+5)
- Tools page: icons and names only, no cards; each row is as tall as its
  longest name, so the page is shorter and has no empty boxes.

Release notes (Play Console):
<en-US>
A cleaner, more compact Tools page.
</en-US>
