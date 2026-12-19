# Iteration 009: Store release validation and feedback review

- **Date:** 2026-12-03 to 2026-12-04 (Mexico City)
- **Status:** Completed
- **Area:** Product, reliability, and analytics
- **Version:** 1.5.0 (Android build 12 and iOS build 15)
- **PR:** None for this iteration. [PR #14](https://github.com/roberto-o-r/ghost-mark/pull/14) delivered 1.5.0.
- **Release state:** Not applicable to this iteration

## Context

[Iteration 008](https://github.com/roberto-o-r/ghost-mark/blob/main/iterations/008-feedback-ios-release.md) introduced optional feedback and the first iPhone/iPad release. Its evidence ends at submission and identifies native iOS document and external-link handoffs as unverified. Its last Android baseline covers 28 days and records 9 device acquisitions, 1 first open, and 6 monthly active devices.

## Options considered

- Selected together: verify the iOS store release and review feedback and store performance. The two checks establish what shipped, how the core workflows behave, and what users have reported.
- Deferred: automate the Android release smoke test and improve editor readability.

## Plan

Confirm public release and merge evidence. On the App Store build, verify UTF-8 import/export, the replacement prompt, draft persistence, and browser and rating links. Use a disposable file and leave the feedback form unsubmitted. Collect GhostMark-only feedback counts and themes, store ratings, and available acquisitions and first opens with dates, definitions, and absolute counts. Assess Android against the previous 28-day baseline where windows and definitions are comparable. Completion requires on-device results, available private dashboard and form evidence, and a record of the prior release's current state.

## What was done

- Completed: verified the prior PR merge, both public listings, and Android production build and rollout in Play Console.
- Completed: checked the Eunoia feedback form by app and reviewed Android growth, ratings, and written reviews.
- Completed on December 4: checked the iOS production build, release history, ratings, and acquisition metrics after the owner signed in to App Store Connect. The store and feedback review is complete.
- Completed on December 4: the owner confirmed that the App Store release was installed on their iPhone and working as expected. The iteration used this confirmation for device acceptance.

## Validation

- Play Console identifies version 12 (1.5.0) at 100% production rollout, released November 20, 2026. Google Play publicly displays the 1.5.0 release notes.
- The [Mexican App Store listing](https://apps.apple.com/mx/app/ghostmark-markdown-editor/id6836976147) is live for iPhone and iPad. [App Store Connect version history](https://appstoreconnect.apple.com/apps/6836976147/distribution/activity/ios/versions) shows Ready for Distribution on November 29, 2026, and the production version page shows build 15.
- App Review notes reference a recording on an iPhone 16 Pro running iOS 27.2.1 that demonstrates editing, formatting, preview, saving through Files, clearing the editor, and opening the menu. This iteration verified the notes and attachment listing.
- The owner reported that the installed App Store build worked as expected in response to the iPhone validation checklist. Device acceptance is owner-reported. Individual results for UTF-8 import/export, the replacement prompt, restart persistence, and link handoffs were not collected separately.

## Release or submission

No release or merge is required for this investigation. [PR #14](https://github.com/roberto-o-r/ghost-mark/pull/14) merged as `612be6c`. Android 1.5.0 build 12 went live at full rollout on November 20. The iOS submission recorded in iteration 008 used build 13. Apple rejected the version on November 20, and its history shows a new submission on November 27. Build 15 reached Ready for Distribution on November 29 and is publicly available in Mexico.

## Results

- Feedback form: 0 GhostMark responses. The single response to the shared form was for another app.
- Android Grow overview, November 5–December 2: 45 device impressions, 7 device acquisitions, 7 monthly active devices, and first opens unavailable. The default listing showed 25.81% conversion; its metric is separate from device impressions and acquisitions. Play's main dashboard also shows 7 acquisitions and reports 6 monthly active devices, so the active-device count depends on the view used.
- Android ratings: default Google Play rating 3.857 from 7 users. Play displayed no recent rating for its last-28-days view. Five written reviews were visible through December 3, with the newest dated April 3, 2026. Zero written reviews followed the November 20 release.
- The 28-day reporting window includes 15 days before the Android rollout and 13 days from the rollout onward. The 7 acquisitions are a snapshot alongside the older recorded 9, with an overlapping window and too few observations to estimate release impact. There is no current first-open comparison because Play reports missing data.
- iOS App Analytics reports 10 impressions and 1 first-time download in the launch period through December 2 (UTC). All displayed activity falls on November 30–December 2, with the download on December 2. The opt-in retention and crash panels report insufficient data. Ratings and Reviews shows 0 ratings and 0 written reviews across all storefronts.

## Follow-up

- **Metrics to monitor:** GhostMark feedback and ratings in absolute counts, Android acquisitions and first opens, iOS downloads, and reports about startup or file handling.
- **Review dates:** 2026-12-21 for Android (November 20–December 17) and 2026-12-29 for iOS (November 29–December 26). Each covers 28 days from the release date with time for reporting lag.
- **Risks and limitations:** Low volume limits comparisons. Store metrics can have different definitions and update schedules. Local Git predates PR #14 and contains a user edit to the backlog. This record reconciles the verified public state without editing the older notes or backlog.
- **Ideas for future iterations:** Android release smoke automation and editor readability.
