# Iteration 010 — iOS release build number

- **Date:** 2026-12-14 (Mexico City)
- **Status:** Completed
- **Closed:** 2026-12-14
- **Area:** Engineering and release operations
- **Version:** GhostMark 1.5.0, production iOS build 15
- **Validation build:** 1.5.0 (16)
- **PR:** [#15](https://github.com/roberto-o-r/ghost-mark/pull/15), merged as `64d07ba`
- **Release state:** No app release applicable

## Context

Iteration 009 recorded that iOS build 15 reached production. A fresh fetch on December 14 confirmed that [GitHub main at `612be6c`](https://github.com/roberto-o-r/ghost-mark/blob/612be6c6057678b9598e609a83f597cc46723eed/tool/build_ios_release.sh), the merge commit for PR #14, still passed `--build-number=13`.

The owner selected the iOS build-number guard. Editor readability and store discovery remain future opportunities.

## What changed

- Reconciled the draft with the fetched upstream revision in the `codex/ios-release-build-number` worktree. The original checkout's backlog edit and four drafts were preserved.
- The script requires one positive integer without leading zeroes and rejects builds at or below 15 before calling Flutter. It passes the supplied number to `flutter build ipa` with the current App Store export options and ratings app ID.
- The script requires exactly one regular IPA with a file change time after the build marker and verifies the main app's `CFBundleVersion`. macOS `find` compares timestamps with sub-second precision, which also avoids accepting a stale file based on a future modification time.
- The README and [iOS release guide](../docs/IOS-RELEASE.md) document the build-number argument. The 1.5.0 release notes identify build 13 as an earlier submission.

## Validation

- `/bin/bash -n tool/build_ios_release.sh` passed on macOS Bash 3.2.
- A temporary harness with stubbed Flutter passed 30 behavioral checks with real ZIP and plist fixtures. Fourteen invalid input cases failed before Flutter ran, including omitted, malformed, extra, zero, build 13 and build 15 inputs. The packaging cases verified Flutter's command sequence and arguments, matching binary and XML plists, and a fresh IPA alongside a stale one. The failure cases covered missing, stale, future-dated stale and multiple IPAs, mismatched build numbers, missing or invalid metadata, and a nonzero Flutter exit.
- `./tool/build_ios_release.sh 16` completed with Flutter 3.47.7 and Xcode 27.2. Flutter analysis reported no issues and all 53 app tests passed. Xcode archived and exported `ghost_mark/build/ios/ipa/GhostMark.ipa`, and the script verified build 16.
- Independent inspection of the exported app confirmed `io.eunoialab.ghostmark`, `CFBundleShortVersionString=1.5.0`, and `CFBundleVersion=16`. `codesign --verify --deep --strict` passed using the local macOS trust store and the signature identified Apple Distribution. IPA SHA-256 was `1605de2b2eea3f2fdb1642dadb44ea0c926c37c6e030d324b4c8e7998d88a829`.

## Release and follow-up

PR #15 was squash-merged on December 14, 2026, and all five merged files matched the validated branch. Build 16 was exported for local validation. The IPA stayed local. App Store Connect availability and upload validation are outside this iteration.

At the next iOS packaging run, use an available build number greater than the production baseline. After a later build reaches production, update `last_released_build` in the script.
