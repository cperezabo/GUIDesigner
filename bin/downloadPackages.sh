#!/bin/bash
# Downloads the packages that GUIDesigner-Development requires

set -euo pipefail

cuisenv clone SVG
cuisenv clone Numerics
cuisenv clone npapagna/cuis-code-coverage
cuisenv clone hernanwilkinson/Cuis-Smalltalk-Refactoring
cuisenv clone hernanwilkinson/cuis-finder-asWidget
cuisenv clone hernanwilkinson/Cuis-University
cuisenv clone joelcamera/cuis-pro-extras
# cuisenv clones only the default branch, and GitClient is in this one
git clone --quiet --depth 1 --branch proof-of-concept https://github.com/npapagna/cuis-git-client.git .cuis/cuis-git-client
