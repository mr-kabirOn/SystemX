# Play Console answers

Prepared answers for the forms under Play Console › Policy and programs ›
App content. They match the code as built: internet used only for the
on-demand IP lookup, no SDKs that collect data, everything else on the
device.

## Privacy policy
`https://mrsheikh-dev.github.io/SystemX/privacy.html`
(Publish it first: see README step 4.)

## Ads
Does your app contain ads? **No.**

## App access
All functionality is available without special access. **No login required.**

## Content rating (IARC questionnaire)
- Category: **Utility, Productivity, Communication or Other**
- Violence, sexuality, language, controlled substances, gambling: **No** to all
- Does the app let users interact or exchange content? **No**
- Does the app share the user's location with others? **No**
- Does the app allow purchases of digital goods? **No**
Expected result: Everyone / PEGI 3.

## Target audience and content
- Target age groups: **18 and over** (you may add 13–17). Do not select
  under 13; the app is not designed for children.
- Could the store listing unintentionally appeal to children? **No.**

## News app
**No.**

## Health apps
**No** (it reports device health, not personal health).

## Financial features
**None.**

## Government app
**No.**

## Data safety
Google counts any data an app sends off the phone as "collected", even
when it is only used for a moment ("processed ephemerally"); such data
must be declared in the form, though Google doesn't show it on the
listing. Google also says an IP address used to work out a location is
declared as **approximate location**. The IP lookup does exactly that,
so declare it as below. Everything else stays on the phone and is not
declared.

1. Does your app collect or share any of the required user data types?
   **Yes.**
2. Is all of the user data collected by your app encrypted in transit?
   **Yes** (the lookup uses HTTPS).
3. Which of the following methods of account creation does your app
   support? **My app does not allow users to create an account.**
4. Do you provide a way for users to request that their data is deleted?
   **No** is accurate: nothing is kept that could be deleted (the lookup
   result is never stored). On-device history is removed with
   Settings › Clear all history or by uninstalling; you can mention that
   if the form offers a text box.
5. Data types: tick only **Location › Approximate location**.
   - Collected: **Yes**. Shared: **No**. (Google doesn't count a transfer
     the user starts and expects, such as tapping Look up, as sharing.)
   - Is this data processed ephemerally? **Yes** (shown, never stored).
   - Is this data required, or can users choose? **Users can choose**
     (nothing is sent unless they tap Look up).
   - Why is this data collected? **App functionality** only.
6. Leave every other data type unticked: device information, test
   results, history, screen time, data usage and app lists are read and
   kept on the phone only and never sent anywhere.

Note: the services named in the policy (ipinfo.io, ipwho.is, ipapi.co,
ipify.org) receive the request directly from the phone. Before
submitting, read their current privacy policies; remove any you're not
comfortable with from `ipLookupServices` in
lib/features/tools/ip_lookup.dart.

Google Play's in-app review and update libraries run inside the Play
Store app; Google's own data handling is covered by Google and is not
declared by apps.

## Foreground service declaration (Android 14+ specialUse)
Play Console › App content › Foreground service permissions.

- Type: **Special use**
- Subtype (already in the manifest): "Optional live device status
  (battery, temperature, charging power, network speed, memory) that the
  user turns on in Settings and can stop from the notification."
- Description for the form:
  "SystemX offers an optional ongoing notification that shows live device
  status: battery level, temperature, charging power, network speed and
  memory use, with an internet speed number in the status bar. The optional
  floating monitor (screen FPS, RAM, battery and download speed shown over
  other apps) runs in the same service. Both are off by default. The user
  turns them on in the app and can stop them from the notification or in
  the app. While it runs, the same process records the battery history and
  sends the battery alerts the user turned on. Charging power and network
  speed are rates measured between readings a few seconds apart, which a
  periodic job cannot provide. With the screen off it reads only once a
  minute. It restarts after a reboot only if the user left it on. No other
  foreground service type fits: this is not media, location, data sync,
  health, phone call or a connected device."
- User impact if deferred: "The live readings in the notification would
  stop updating, which is the feature the user asked for."
- Video: record 30 s on your phone: open Settings › Alerts and live status,
  turn on Live status notification, pull down the shade to show it updating,
  then tap Stop live status. Upload to YouTube as unlisted and paste the
  link.

## Permissions declarations
None of the restricted permissions are used (no SMS, call log, all-files
access, QUERY_ALL_PACKAGES, background location, accessibility or
exact alarms), so no extra declaration forms appear.

Two things a reviewer may ask about:
- **Usage access (PACKAGE_USAGE_STATS)**: a special access the user turns
  on in Android Settings from the Apps or Screen time screen. It is used to
  read each app's storage and cache size (StorageStatsManager) and, for
  Screen time, usage events (UsageStatsManager): time on screen per app,
  opens, unlocks and daily screen-on time; for Data usage, per-app Wi-Fi
  and mobile data from NetworkStatsManager. Nothing is stored or sent; the
  app sends nothing off the phone except the on-demand IP lookup. Off
  unless the user enables it.
- **Seeing installed apps**: the Apps screen lists apps with a launcher
  icon, through a `<queries>` launcher intent; a home-screen `<queries>`
  entry lets Screen time leave launchers out of its list. Screen time
  names the apps that appear in Android's usage records. QUERY_ALL_PACKAGES
  is not requested.

If Play asks why the app needs Usage access, answer:
"Screen time and Data usage are core features: it shows the user's daily screen-on time and
how long each app was used, with an on-device battery estimate per app, and
how much Wi-Fi and mobile data each app used. The
same access shows each app's storage and cache size. It is optional,
explained in the app before the user opens the system setting, and the data
never leaves the device (the only network request is the IP lookup the
user taps)."

## Note for reviewers: CPU stress test
The CPU stress test only runs while its screen is open, at background
thread priority, for at most 3 minutes, and stops at 45 °C battery,
severe thermal status or low battery. It doesn't run in the background.

## Release notes (first release)
en-US: "First release: every spec, battery health measured on each charge,
screen time with time and estimated battery per app, a 32-test checkup, a
used phone check with PDF report, CPU stress, refresh rate and touch tests,
alerts, widgets and a live status notification. English and Bangla."

bn-BD: "প্রথম সংস্করণ: প্রতিটি স্পেসিফিকেশন, প্রতিটি চার্জে পরিমাপকৃত
ব্যাটারির স্বাস্থ্য, অ্যাপভিত্তিক সময় ও আনুমানিক ব্যাটারি খরচসহ স্ক্রিন টাইম,
৩২টি পরীক্ষার পূর্ণাঙ্গ চেকআপ, PDF প্রতিবেদনসহ ব্যবহৃত ফোন যাচাই, সিপিইউ
চাপ পরীক্ষা, রিফ্রেশ রেট ও স্পর্শ পরীক্ষা, সতর্কবার্তা, উইজেট এবং তাৎক্ষণিক
অবস্থার বিজ্ঞপ্তি। ইংরেজি ও বাংলা।"

## Note for reviewers: IP lookup and Display over other apps
- INTERNET is used only by Tools › IP lookup, when the user taps Look up
  (HTTPS request to ipinfo.io, falling back to ipwho.is, ipapi.co or
  ipify.org). Nothing runs in the background online.
- SYSTEM_ALERT_WINDOW ("Display over other apps") is used only for the
  optional floating monitor (FPS, RAM, battery) that the user turns on in
  Tools › Floating monitor. It is explained before Android's settings page
  opens, draws only its own small box and runs inside the live status
  foreground service (no second service).
