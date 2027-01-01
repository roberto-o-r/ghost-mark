# Iteration 012 — Remote image settings and empty preview

- **Date:** 2027-01-01 (Mexico City)
- **Status:** Awaiting mobile release or submission upon merge of PR #17
- **Area:** Product and engineering
- **Version:** 1.5.0 (development base)
- **PR:** [#17](https://github.com/roberto-o-r/ghost-mark/pull/17)
- **Release state:** Prepared locally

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
- Completed: opened PR #17 and received owner authorization to merge.
- Pending: Android and iOS release preparation and submissions.

## Validation

- Reproduced the empty preview regression at 320 logical pixels. The preview content measured 32 pixels against 268 for the editor. The same test passed with both widths at 268 after the fix.
- A separate widget check used a 578 × 1280 pixel viewport with a simulated pixel ratio of 1.4. After both Clear and manual deletion, the empty preview border matched the editor on both sides and spanned about 533 physical pixels.
- Flutter analysis reported no issues. All 62 tests passed. They cover default-off behavior, enabling and disabling from Settings, persistence across reinitialization, draft preservation, explicit browser actions, embedded images, malformed paths, large text and existing preview navigation.
- The Android debug APK and unsigned iOS release app built successfully. Gradle confirmed the internet permission in the merged release manifest. Flutter reported existing Kotlin plugin migration warnings for file_picker and shared_preferences_android.
- Widget tests used mocked preferences and blocked HTTP. They verified the presence or absence of a network image provider. Live loading on a physical device remains unverified.

## Release or submission

The owner authorized the merge of PR #17 into main. Android and iOS release actions require separate authorization. The development base remains 1.5.0.

## Results

Automatic loading is opt-in and the preview keeps its width with an empty document. The setting can be changed without editing the Markdown. The effect on user experience will be assessed after release.

## Follow-up

- **Metrics to monitor:** Reports of image loading, preview layout and settings persistence.
- **Review date:** Pending release.
- **Risks and limitations:** Remote hosts can receive image requests when readers enable automatic loading.
- **Ideas for future iterations:** Editor readability and undo.
