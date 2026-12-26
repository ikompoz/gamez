# Ads plan — AdMob

**Status:** built, and turned on in Remote Config on 2026-12-26. Version 1.0.0
(build 3) and older have no ad SDK, so ads begin with the first version
released after it. The steps left before that release are under "Turning ads
on".

The code follows Quizl's (`lib/services/ads/`, `lib/services/ad_config/`),
changed where Gamez differs: Gamez is for all ages, so Google Play's Families
policy decides what is possible.

## Where ads show

| Place | Built | Why |
|---|---|---|
| Banner at the bottom of Home, 320×50 | Yes | Always visible while choosing a game, never next to a board. Takes no room until an ad has loaded. |
| Full-screen ad on the result of a finished round | Yes | The natural break. It comes 3 s after the result appears, so the player sees it first. |
| Rewarded ad for an extra (a hint, an undo, a skipped level) | No, a later option | The player chooses it, and it pays best. But hints are free today in many games, so it should pay for something new. |
| Banner inside a game | No | Boards need the height, and an ad next to controls gets tapped by mistake. |
| Ads between the games in the Home grid (Quizl has them) | No | With the Home banner that is more than one ad on a page, which the Families policy forbids. |
| Full-screen ad at launch (Quizl has it) | No | Forbidden by the Families policy, and Quizl's rating plan lists it among the causes of low ratings. |
| Full-screen ad on New Game | No | Google Play treats an ad at the start of a level as unexpected. |

The full-screen ad waits for a later round when the player has moved on, has
opened a sheet or dialog, has left the app, or was just asked for a store
review. A player who always starts the next round within 3 s sees none.

Sources: [unexpected ads](https://support.google.com/googleplay/android-developer/answer/12271244),
[Families policy](https://support.google.com/googleplay/android-developer/answer/9893335),
[AdMob on full-screen ads](https://support.google.com/admob/answer/6201362).

## Remote Config

"Default" is what the app uses while a key is not set. In the console,
`ads_enabled` is `true` and the others have their default values.

| Key | Default | Meaning |
|---|---|---|
| `ads_enabled` | `false` | The main switch. Off: the SDK does not start. |
| `ads_home_banner` | `true` | The Home banner. |
| `ads_rounds_between_interstitials` | `3` | A full-screen ad at most every so many finished rounds. `0` turns them off. |
| `ads_minutes_between_interstitials` | `3` | And at most every so many minutes, because some games last seconds. |
| `ads_from_launch` | `2` | No ads before this launch, so a new player's first one has none. |

A phone fetches new values at most every 6 hours, when the app starts. The
switch can differ per platform, country or version with a condition in the
Firebase console.

## All ages

Every request asks for the treatment of children
(`AgeRestrictedTreatment.child`) and ads rated G: nothing personalised. The
advertising ID stays removed on Android, and iOS never asks to track. So there
is no consent form either, which children must not be shown.

If Gamez is declared for 13 and over instead, ads can be personalised and pay
more. That needs Quizl's consent form, its entry in Settings (in all 69
languages), the advertising ID permission, and a new privacy policy.

## Trying it

`flutter run --dart-define=ADS=true` turns ads on in a debug build, from the
first launch, with Google's test ads.

## Turning ads on

The order matters: only a version that contains the real IDs can show ads.

1. AdMob: the two apps and their units exist. Still to check there: video off
   for the interstitials (the Families policy wants ads that close within 5
   seconds) and both apps linked to the Firebase project `ikompoz-gamez`. The
   content rating needs no setting there: the app asks for G in every request.
2. Code: done. The unit IDs are in `lib/services/admob.dart`, the app IDs in
   `AndroidManifest.xml` and `Info.plist`; `test/services/admob_ids_test.dart`
   checks that they fit together.
3. `https://ikompoz.com/app-ads.txt` already lists the publisher
   `pub-2332591842624910`; if the apps go into another account, add that one.
4. Texts: the "no ads" statements are out of the store texts
   (`store_assets/`) and the privacy policy (`public/privacy-policy-gamez.html`
   in the `ikompoz` repo). The policy is live since 2026-12-26; the listings
   still have to be pasted or uploaded.
5. Store forms: "Contains ads" and Data safety in the Play Console, the
   privacy label in App Store Connect.
6. Release that version in both stores. Its release build shows real ads, to
   testers too (TestFlight, internal testing): they must not tap them, or be
   registered as test devices in AdMob.
7. Watch ratings and `game_end` counts. `ads_enabled` set to `false` stops all
   ads, on each phone from its next fetch.
