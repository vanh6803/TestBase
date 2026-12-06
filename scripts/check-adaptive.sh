#!/usr/bin/env bash
# Fails if version-gated UI APIs are used outside Core/DesignSystem/Adaptive/.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"
APP_DIR="$(sed -n 's/^name: *//p' project.yml | head -1)"
ADAPTIVE="${APP_DIR}/Core/DesignSystem/Adaptive/"

PATTERN='glassEffect|GlassEffectContainer|\.glassProminent|buttonStyle\(\.glass\b|ToolbarSpacer|tabBarMinimizeBehavior|tabViewBottomAccessory|scrollEdgeEffectStyle|backgroundExtensionEffect|matchedTransitionSource|navigationTransition|Tab\(role:|#available\(iOS|@available\(iOS|toolbarBackground|presentationBackground'

violations="$(grep -rnE "$PATTERN" "$APP_DIR" --include='*.swift' | grep -v "^${ADAPTIVE}" | grep -vE '^\S+:[0-9]+:\s*///?' || true)"

if [[ -n "$violations" ]]; then
  echo "Có API theo phiên bản nằm ngoài ${ADAPTIVE}:"
  echo "$violations"
  echo "Hãy dùng wrapper ds* trong Adaptive/ (xem .claude/skills/building-adaptive-components)."
  exit 1
fi
echo "OK: API theo phiên bản chỉ nằm trong ${ADAPTIVE}"
