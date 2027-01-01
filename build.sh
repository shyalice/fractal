#!/bin/zsh
set -e
set -o pipefail
cd "${0:a:h}"

bundle_args=()
if [[ -n ${BID:-} ]]; then bundle_args=(PRODUCT_BUNDLE_IDENTIFIER="$BID"); fi
tools/make_source.py source --inline jinsb/default_source.json >/dev/null
tools/make_stay.py
xcodebuild -project jinsb.xcodeproj -scheme jinsb -configuration Debug -sdk iphoneos -derivedDataPath build \
  DEVELOPMENT_TEAM="${TEAM:-76QDYF5NP6}" "${bundle_args[@]}" ARCHS=arm64e ONLY_ACTIVE_ARCH=NO \
  -allowProvisioningUpdates build 2>&1 | grep -E " error:|BUILD (SUCCEEDED|FAILED)"
