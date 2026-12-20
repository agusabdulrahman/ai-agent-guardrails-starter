#!/usr/bin/env bash
# Satu perintah verifikasi untuk proyek Flutter/Dart.
set -euo pipefail

bash scripts/check-suppressions.sh
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos --fatal-warnings
flutter test
