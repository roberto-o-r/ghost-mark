#!/usr/bin/env bash

set -euo pipefail

last_released_build=15

if [[ $# -ne 1 || ! ${1:-} =~ ^[1-9][0-9]*$ ]]; then
  echo "Usage: $0 <positive integer build number>" >&2
  exit 1
fi

build_number=$1
# Compare digit counts before comparing equal-length numbers as strings.
if [[ ${#build_number} -lt ${#last_released_build} ]] ||
   { [[ ${#build_number} -eq ${#last_released_build} ]] && [[ ! $build_number > $last_released_build ]]; }; then
  echo "Build number $build_number must be greater than the last released iOS build ($last_released_build)." >&2
  exit 1
fi

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_dir/ghost_mark"

flutter pub get
flutter analyze --no-pub
flutter test --no-pub

build_started=$(mktemp "${TMPDIR:-/tmp}/ghostmark-ios-build.XXXXXX")
trap 'rm -f "$build_started"' EXIT

flutter build ipa --release \
  --build-number="$build_number" \
  --export-options-plist=ios/ExportOptions.plist \
  --dart-define=IOS_APP_STORE_ID=6836976147

# Flutter can report success when archiving succeeds but IPA export fails.
# macOS find compares file change times with sub-second precision.
shopt -s nullglob
exported_ipas=()
for ipa in build/ios/ipa/*.ipa; do
  new_ipa=$(find "$ipa" -prune -type f -cnewer "$build_started" -print)
  if [[ -n $new_ipa ]]; then
    exported_ipas+=("$ipa")
  fi
done

if [[ ${#exported_ipas[@]} -ne 1 ]]; then
  echo "Expected one newly exported IPA in build/ios/ipa. Found ${#exported_ipas[@]}." >&2
  exit 1
fi

ipa=${exported_ipas[0]}
if ! app_plist=$(unzip -Z -1 "$ipa" |
     awk -F/ '$1 == "Payload" && NF == 3 && $2 ~ /[.]app$/ && $3 == "Info.plist"') ||
   [[ -z $app_plist || $app_plist == *$'\n'* ]] ||
   ! actual_build=$(unzip -p "$ipa" "$app_plist" | plutil -extract CFBundleVersion raw -expect string -o - -- -); then
  echo "Could not read the app build number from $ipa." >&2
  exit 1
fi

if [[ $actual_build != "$build_number" ]]; then
  echo "$ipa contains build $actual_build. Expected build $build_number." >&2
  exit 1
fi

echo "Verified iOS build $build_number in $ipa."
