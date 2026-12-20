#!/bin/bash

set -euo pipefail

LIVE_TYPING_FEATURES=""
case "${1:-}" in
  --live-typing) LIVE_TYPING_FEATURES="LiveTyping ExtraRefactoringsLiveTyping MCPServerLiveTyping MCPServerLiveTypingRefactorings" ;;
  "") ;;
  *) echo "Usage: $0 [--live-typing]" >&2; exit 1 ;;
esac

./bin/downloadPackages.sh
cuisenv clone hernanwilkinson/Cuis-MCPServer

if [ -n "$LIVE_TYPING_FEATURES" ]; then
  cuisenv clone hernanwilkinson/LiveTyping
  # LiveTyping needs its own VM (macOS only). cuis opens the one in .cuis/base
  curl --fail --location --progress-bar --output .cuis/LiveTypingVM.zip https://github.com/hernanwilkinson/LiveTyping/releases/download/LiveTypingVM/LiveTypingVM.zip
  unzip -q .cuis/LiveTypingVM.zip -d .cuis
  rm -r .cuis/base/CuisVM.app .cuis/LiveTypingVM.zip
  mv .cuis/LiveTypingVM.app .cuis/base/CuisVM.app
fi

# requireFeatures.st makes the VM exit with an error when a package can not be installed,
# so this script stops instead of leaving a half built image (the -r option of Cuis exits with 0)
# LIVE_TYPING_FEATURES should not be quoted to ensure each feature is passed separately
VMOPT="-headless" cuis \
  -s bin/requireFeatures.st \
    GUIDesigner-Development \
    JSON \
    WebClient \
    MCPServer \
    MCPServerExtraRefactoring \
    $LIVE_TYPING_FEATURES \
  -d "|window|
      window := Browser open.
      window model setSelectedSystemCategory: 'GUIDesigner'.
      window fullScreen" \
  -d "[ TranscriptWindow allInstancesDo: [ :window | window delete ].
        Smalltalk saveAndQuit ] fork"
