# iOS release build numbers

With Flutter, Xcode, the Apple Distribution identity, and the `GhostMarkAppStore` provisioning profile installed, run the script from the repository root. Use a number that is higher than the last production build and available in App Store Connect.

```bash
./tool/build_ios_release.sh 16
```

The script records build 15 as the production baseline. Pass exactly one positive integer without leading zeroes. The script rejects invalid input and numbers at or below 15 before calling Flutter. It runs analysis and tests, exports the signed IPA using the existing iOS export options, and checks `CFBundleVersion` inside the newly exported IPA. The script exits unsuccessfully if it cannot find exactly one newly exported IPA or if the build number is missing or differs from the requested number. Use the verified IPA path printed by the script for the App Store Connect upload.

After a build reaches production, update `last_released_build` in `tool/build_ios_release.sh` to that number.
