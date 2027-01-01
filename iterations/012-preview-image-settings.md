# Iteration 012 — Remote image settings and empty preview

- **Date:** 2027-01-01 (Mexico City)
- **Status:** Awaiting release or submission
- **Area:** Product and engineering
- **Version:** 1.6.0 (Android build 13 and iOS build 16)
- **PR:** [#17](https://github.com/roberto-o-r/ghost-mark/pull/17)
- **Release state:** Prepared and signed locally

## Context

The preview renderer creates a NetworkImage for remote Markdown images without a tap. The owner also reported that the bordered preview collapses to the left when the editor is empty.

## Options considered

- Selected with the owner’s changes: let readers opt in to automatic remote images in Settings and fix the empty preview layout.
- Deferred: undo for destructive actions, editor typography and store performance review.

## Plan

Make remote image loading an explicit, device-local choice. Add a Settings screen accessible from Edit and View. Default to off for fresh and existing installations. Offer a deliberate browser action for individual web images while off. Keep the original inline rendering when enabled. Match the empty preview width to the editor and preserve the saved draft, existing links and heading navigation.

Reproduce the layout issue, add targeted widget checks for the settings flow and preview, run analysis and the full suite, and check both platforms where practical. Success requires no automatic network image provider while disabled, preference persistence, and a full-width empty preview. Scope covers the two requested changes. Release requires an authorized source merge and separate Android and iOS submissions.

## What was done

- Completed: selected scope and created a clean worktree from GitHub main.
- Completed: added **More options → Settings → Load remote images** on Edit and View. The setting is stored locally and defaults to off. When off, remote images offer an explicit browser action with the image description. When on, the existing renderer handles inline images.
- Completed: stretched the preview container across the available width. Added the Android internet permission to the main manifest for opted-in image loading and documented the setting in the README.
- Completed: added nine regression checks and built local Android and iOS artifacts.
- Completed: merged PR #17 as `ca1512a` and verified the merged source against the reviewed branch.
- Completed: prepared 1.6.0 release notes and built signed local Android and iOS candidates. The release branch is `codex/ghostmark-1.6.0-release`.
- Pending: release PR merge and Android and iOS store submissions.

## Validation

- Reproduced the empty preview regression at 320 logical pixels. The preview content measured 32 pixels against 268 for the editor. The same test passed with both widths at 268 after the fix.
- A separate widget check used a 578 × 1280 pixel viewport with a simulated pixel ratio of 1.4. After both Clear and manual deletion, the empty preview border matched the editor on both sides and spanned about 533 physical pixels.
- Flutter analysis reported no issues. All 62 tests passed. They cover default-off behavior, enabling and disabling from Settings, persistence across reinitialization, draft preservation, explicit browser actions, embedded images, malformed paths, large text and existing preview navigation.
- The Android debug APK and unsigned iOS release app built successfully. Gradle confirmed the internet permission in the merged release manifest. Flutter reported existing Kotlin plugin migration warnings for file_picker and shared_preferences_android.
- Widget tests used mocked preferences and blocked HTTP. They verified the presence or absence of a network image provider. Live loading on a physical device remains unverified.
- Native integration tests on a fresh Android API 37 emulator and an iOS 26.5 iPhone 17 Pro simulator used the same app source and a public HTTPS image. Both recorded zero image requests with the switch off, one request with it on, a decoded 512 × 512 image and zero further requests after turning it off. The initial test observer reset too late for Flutter’s teardown check. Resetting it before the test returned resolved the failure on both platforms.
- The signed Android APK also displayed the placeholder, rendered the image after enabling the setting, and restored the placeholder after disabling it. Clearing the test draft produced a full-width preview.
- Both release scripts passed analysis and all 62 tests. Android plugin registration, the bundle signature, the established upload certificate, APK signing and 16 KB ZIP alignment passed. The release APK reports version 1.6.0 build 13 and the internet permission. The iOS script verified build 16, and independent extraction confirmed version 1.6.0 and the Apple Distribution signature with strict code signing verification.

## Release or submission

PR #17 is merged into main. The signed artifacts were built for local validation. The owner authorized the release PR, merge and submission to both stores for review. The iOS runtime test used a simulator build because the distribution IPA targets physical iOS devices.

| Artifact | SHA-256 |
|---|---|
| Android AAB | `27dd728f03c7a9d2a3c09e5b6b7232442e4e6ffa2e3c9d1671ac2b728d54cbe0` |
| Android APK | `7d3c0eca4f6f0b416b5de54189acc08adad3f81ddd18be4d1d382fc0e903d48c` |
| iOS IPA | `a22914255022cd0a01c4321c18bb27ac47b581e41adf05b015554d0da4f4711d` |

## Results

Automatic loading is opt-in and the preview keeps its width with an empty document. The setting can be changed without editing the Markdown. The effect on user experience will be assessed after release.

## Follow-up

- **Metrics to monitor:** Reports of image loading, preview layout and settings persistence.
- **Review date:** Pending release.
- **Risks and limitations:** Remote hosts can receive image requests when readers enable automatic loading.
- **Ideas for future iterations:** Editor readability and undo.
