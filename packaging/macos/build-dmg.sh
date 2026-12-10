#!/bin/bash
# Đóng gói TAKI ONE NOTE cho macOS: electron-builder dựng .app, ký ad-hoc cả gói, rồi tạo .dmg (kéo vào Applications).
#   bash packaging/macos/build-dmg.sh <x64|arm64> <tệp .dmg ra>
# Chạy ở gốc repo bản cài sau packaging/build-web.sh (mã nguồn ở src/).
#
# Chưa có chứng chỉ Apple nên ký ad-hoc: gói Electron chỉ mang chữ ký của trình liên kết, tải về máy chip Apple sẽ bị
# macOS báo "bị hỏng" và không cho mở. Ký ad-hoc cả gói (có niêm phong tài nguyên) thì macOS chỉ coi là ứng dụng chưa
# xác minh: người dùng mở được bằng chuột phải → Open hoặc Privacy & Security → Open Anyway.
set -euo pipefail
ARCH=${1:-}; DMG=${2:-}
case "$ARCH" in x64|arm64) ;; *) echo "Dùng: build-dmg.sh <x64|arm64> <tệp .dmg>"; exit 2 ;; esac
[ -n "$DMG" ] || { echo "Thiếu tên tệp .dmg"; exit 2; }
mkdir -p "$(dirname "$DMG")"
DMG="$(cd "$(dirname "$DMG")" && pwd)/$(basename "$DMG")"
NAME="TAKI ONE NOTE"

cd src/desktop
rm -rf release
CSC_IDENTITY_AUTO_DISCOVERY=false npx electron-builder --mac dir "--$ARCH" --publish never
APP=$(find release -maxdepth 2 -type d -name "$NAME.app" | head -n1)
[ -n "$APP" ] || { echo "Không thấy $NAME.app trong release/"; ls -R release | head -20; exit 1; }

xattr -cr "$APP"
codesign --force --deep --sign - "$APP"
codesign --verify --deep --strict "$APP"
echo "Đã ký ad-hoc: $(lipo -archs "$APP/Contents/MacOS/$NAME")"

STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT
ditto "$APP" "$STAGE/$NAME.app"
ln -s /Applications "$STAGE/Applications"
rm -f "$DMG"
# hdiutil trên máy CI đôi khi báo "Resource busy": thử lại vài lần
for i in 1 2 3; do
  if hdiutil create -quiet -volname "$NAME" -srcfolder "$STAGE" -fs HFS+ -format UDZO -ov "$DMG"; then break; fi
  [ "$i" = 3 ] && { echo "hdiutil create lỗi 3 lần"; exit 1; }
  sleep 10
done
echo "Đã tạo $(basename "$DMG") ($(du -h "$DMG" | cut -f1))"
