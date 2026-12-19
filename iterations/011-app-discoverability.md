# Iteration 011 — Improve GhostMark discoverability

- **Date:** 2026-12-18 (Mexico City)
- **Status:** Completed upon merge of PR #16
- **Closed:** 2026-12-18 (effective upon merge)
- **Area:** Growth
- **Version:** 1.5.0 (Android build 12 and iOS build 15)
- **PR:** [#16](https://github.com/roberto-o-r/ghost-mark/pull/16)
- **Release state:** GitHub About published; Google Play listing submitted — review pending

## Context

GhostMark's public repository links to Google Play only and has no description, homepage, or topics. Both mobile stores carry GhostMark. [Iteration 009](009-store-release-validation.md) established a low-volume acquisition baseline and scheduled post-release reviews. Live listings were checked on December 18, 2026.

## Options considered

- Selected: improve discovery through the public repository and store search positioning.
- Deferred: editor typography, undo for destructive actions, and math in the preview.

## Plan

Make the public source repository a useful download and discovery destination for Android and iOS. Hypothesis: accurate platform links, a specific project description and relevant topics make the project easier to find and install.

- Add both platform links and a concise, accurate value proposition near the top of the README.
- Prepare GitHub About metadata and relevant search topics. Verify whether an existing product homepage is suitable.
- Review the current store titles, descriptions and discoverability guidance. Prepare an evidence-based metadata proposal for owner review, with future Apple keyword options if relevant.
- Record the prior acquisition baseline and define comparable review windows. Record what the public changes can be verified to achieve and use absolute counts when measuring impact.
- Verify all links, claims, and metadata character limits. Keep this work to discovery and documentation, with no app version change, paid promotion, tracking or outreach.
- A successful merge of the README and accepted GitHub About updates will deliver the repository discovery work. Any approved store metadata change requires separate publication or submission and verification of its acceptance. Apple metadata proposals for a future version remain research.

## What was done

- Completed: selected opportunity and created isolated worktree.
- Completed: updated the README introduction, Android and iOS download links, and description. Checked both direct store URLs.
- Completed: audited the live Google Play and App Store listings and prepared accurate Google Play copy in [INFO.md](../INFO.md).
- Completed: prepared public GitHub About metadata. The existing repository has an empty description, homepage and topics, and GitHub Pages is disabled.
- Completed: reconstructed the [iteration index](INDEX.md) from the prior records and reconciled the verified merges and production release states of iterations 008 and 010. Copied the local 009 record for review so its metrics remain attributable.
- Completed: the owner authorized publication of the GitHub changes and the Google Play listing. Published the approved repository description and nine topics, then verified them via the GitHub API.
- Completed: replaced the default en-US short and full descriptions in Play Console. Submission 11 was accepted on December 18, 2026 at 22:33 Mexico City time.
- Completed upon merge: publish the validated README, store copy and iteration documentation through PR #16.

### Published GitHub About metadata

- Description — Private, offline Markdown editor for Android, iPhone and iPad. One-tap formatting, preview and local autosave.
- Topics — markdown, markdown-editor, text-editor, flutter, dart, android, ios, offline-first, open-source.
- Homepage candidate — a dedicated GhostMark product page. The Eunoia source contains the GhostMark privacy policy, and the verified cross-platform download destination is the GitHub README.

### Store search positioning

| Field | Observed | Proposed |
|---|---|---|
| Google Play app name | GhostMark: Markdown Editor | Retain the accurate name |
| Google Play short description | Distraction-free Markdown editor with one-tap formatting and instant preview. | Write Markdown notes offline with one-tap formatting, preview, and .md export. |
| Google Play full description | Describes basic preview and Markdown file opening | [Updated copy in INFO.md](../INFO.md) featuring selectable preview, heading navigation, unrestricted UTF-8 file opening, local autosave and optional feedback |
| App Store name | GhostMark: Markdown Editor | Retain the accurate name |
| App Store subtitle | Write, format, preview notes | Retain the subtitle |
| App Store full description | Covers current editing, preview, file, starter and feedback features | Review for a later version |
| App Store keywords | Visible only in App Store Connect | Candidate to compare with existing keywords at the next metadata opportunity |

Possible English App Store keywords (87/100 characters): `offline,plain text,checklist,readme,draft,journal,document,local,private,code,file,blog`. This candidate uses relevant feature and use-case terms. It is a hypothesis to compare with the existing private keyword field and any search-source evidence.

Official guidance includes [Google Play listing best practices](https://support.google.com/googleplay/android-developer/answer/13393723), [App Store search](https://developer.apple.com/app-store/search/), [GitHub repository topics](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/classifying-your-repository-with-topics).

## Validation

- Direct HTTPS requests returned HTTP 200 for the [Google Play listing](https://play.google.com/store/apps/details?id=com.eunoia.ghost_mark) and [App Store listing](https://apps.apple.com/app/id6836976147). Apple lookup in Mexico returned version 1.5.0 and the expected app name. The existing GhostMark privacy URL also returned HTTP 200.
- The pre-change Play metadata was read directly from the live store page. It omitted later preview and file-opening improvements. Play Console also displayed a promotion-guideline warning on the previous short description for price or promotion keywords. The submitted copy addresses the features and uses different language. Promotion eligibility remains to be observed. Apple already describes the current feature set.
- Checked the proposed Google Play copy and Apple keyword candidate against documented length limits and the 1.5.0 implementation. The proposed GitHub topics are supported by the project.
- The GitHub API returned the approved description and all nine topics on December 18.
- Play Console displayed 78/80 and 1040/4000 characters for the short and full descriptions. The publishing queue listed exactly the two approved text changes. Submission activity identified submission 11 as In review. Managed publishing is off.
- Verified PR #16 contains the seven approved documentation files and is mergeable. The README publication is effective when that PR merges.

## Release or submission

GitHub About metadata was published and verified on December 18. The authorized repository publication is effected by the merge of [PR #16](https://github.com/roberto-o-r/ghost-mark/pull/16). Google Play accepted submission 11 for the default English (United States) listing, containing the revised short description and full description. Submission activity showed In review, and Publishing overview showed automated quick checks in progress. Managed publishing is off, so approved changes can go live automatically. The new listing is submitted — review pending. The existing 1.5.0 mobile binaries are the production versions. The Apple keyword candidate is future research.

## Results

Pre-change measures available as of December 18 (store dashboards were checked before submitting the listing):

| Channel | Window | Measures |
|---|---|---|
| GitHub [traffic API](https://docs.github.com/en/rest/metrics/traffic) | December 4–17, 2026 (UTC) | 8 repository views (3 unique), 38 clones (26 unique) |
| Google Play Grow overview | Latest 28-day view on December 18, 2026 | 34 device impressions, 7 device acquisitions, 3 device first opens, 9 monthly active devices, 26.92% default listing conversion |
| Google Play store listings | November 18–December 15, 2026 | 11 visitors, 3 unique install clicks, 27% click-through; default listing row 12 visitors and 16.7% conversion |
| Google Play Grow overview (earlier baseline, iteration 009) | November 5–December 2, 2026 | 45 device impressions, 7 acquisitions, 25.81% default listing conversion |
| App Store | Launch period through December 2, 2026 (iteration 009) | 10 impressions, 1 first-time download |
| Optional feedback | Through December 4, 2026 (iteration 009) | 0 GhostMark responses |

GitHub view and clone counts are repository traffic, and clones can include automated activity and development work. They are distinct from app installations. Store counts use their respective platform definitions.

The GitHub metadata publication and accepted listing submission are verified. The README contains both verified store links and is published upon merge of PR #16. Acquisition impact will be assessed directionally using absolute counts, source breakdowns where available, and corresponding comparison windows.

## Follow-up

- **Metrics to monitor:** Google Play store impressions, acquisitions and first opens; App Store first-time downloads and impressions by source where available; GitHub repository traffic; feedback and reviews in absolute counts.
- **Review dates:** 2026-12-21 (Android) and 2026-12-29 (iOS) for the prior 1.5.0 release; 2027-01-03 for GitHub traffic (December 19–January 1); 2027-01-18 for the first 28-day Google Play submission follow-up (December 19–January 15). Adjust the Google Play measurement window to the actual public listing date when known.
- **Risks and limitations:** Traffic is low, store metrics have different definitions, and a change in downloads cannot be attributed to this work in isolation.
- **Ideas for future iterations:** editor readability and math support.
