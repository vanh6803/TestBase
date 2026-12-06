#!/usr/bin/env bash
# Đổi tên project từ template: BaseApp -> <NewName>, bundle id -> <prefix>.<newname>
# Dùng: ./scripts/rename.sh <NewName> [bundle_prefix]
# Ví dụ: ./scripts/rename.sh ShopApp com.mycompany
set -euo pipefail

OLD_NAME="BaseApp"
OLD_BUNDLE="com.dev.baseapp"
OLD_REPO_TITLE="BaseRepoIOS"

RAW_NAME="${1:?Cần truyền tên mới, ví dụ: ./scripts/rename.sh ShopApp}"
BUNDLE_PREFIX="${2:-com.dev}"
REPO_TITLE="${3:-$RAW_NAME}"

# Tên phải là Swift identifier hợp lệ: chỉ chữ và số, bắt đầu bằng chữ.
NEW_NAME="$(printf '%s' "$RAW_NAME" | sed -E 's/[^A-Za-z0-9]+/ /g' | awk '{for(i=1;i<=NF;i++) printf toupper(substr($i,1,1)) substr($i,2)}')"
if [[ ! "$NEW_NAME" =~ ^[A-Za-z] ]]; then
  NEW_NAME="App${NEW_NAME}"
fi
NEW_BUNDLE="${BUNDLE_PREFIX}.$(printf '%s' "$NEW_NAME" | tr '[:upper:]' '[:lower:]')"

if [[ "$NEW_NAME" == "$OLD_NAME" ]]; then
  echo "Tên mới trùng tên cũ, bỏ qua."
  exit 0
fi

cd "$(git rev-parse --show-toplevel)"
echo "Đổi $OLD_NAME -> $NEW_NAME, bundle id $OLD_BUNDLE -> $NEW_BUNDLE"

# Thay nội dung trong mọi file text được git theo dõi (trừ script này và workflow).
git ls-files -z | while IFS= read -r -d '' file; do
  case "$file" in
    scripts/rename.sh|.github/*) continue ;;
  esac
  if grep -Iq . "$file" 2>/dev/null; then
    sed -i.bak \
      -e "s/${OLD_BUNDLE}/${NEW_BUNDLE}/g" \
      -e "s/${OLD_REPO_TITLE}/${REPO_TITLE}/g" \
      -e "s/${OLD_NAME}/${NEW_NAME}/g" \
      "$file"
    rm -f "${file}.bak"
  fi
done

# Đổi tên thư mục.
[[ -d "${OLD_NAME}Tests" ]] && git mv "${OLD_NAME}Tests" "${NEW_NAME}Tests"
[[ -d "${OLD_NAME}" ]] && git mv "${OLD_NAME}" "${NEW_NAME}"

echo "Xong. Chạy 'xcodegen' để tạo ${NEW_NAME}.xcodeproj"
