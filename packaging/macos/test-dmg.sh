#!/bin/bash
# Cài thử TAKI ONE NOTE từ .dmg như người dùng (gắn đĩa, chép .app ra thư mục riêng), kiểm chữ ký và kiến trúc,
# chạy thử bằng packaging/smoke-test.cjs, rồi gỡ (xoá .app).
#   bash packaging/macos/test-dmg.sh <tệp .dmg> <x86_64|arm64> <phiên bản>
# Chạy ở gốc repo bản cài (cần src/desktop/node_modules/playwright).
set -euo pipefail
DMG=$1; ARCH=$2; VER=$3
NAME="TAKI ONE NOTE"
ROOT=$(pwd)
MNT=$(mktemp -d); APPS=$(mktemp -d)
cleanup() { hdiutil detach "$MNT" -force >/dev/null 2>&1 || true; rm -rf "$APPS"; }
trap cleanup EXIT

hdiutil attach -nobrowse -readonly -mountpoint "$MNT" "$DMG" >/dev/null
[ -L "$MNT/Applications" ] || { echo "Đĩa thiếu lối tắt Applications"; exit 1; }
ditto "$MNT/$NAME.app" "$APPS/$NAME.app"
hdiutil detach "$MNT" -force >/dev/null

APP="$APPS/$NAME.app"
BIN="$APP/Contents/MacOS/$NAME"
codesign --verify --deep --strict "$APP"
GOT=$(lipo -archs "$BIN")
[ "$GOT" = "$ARCH" ] || { echo "Kiến trúc $GOT, mong đợi $ARCH"; exit 1; }
PLIST_VER=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$APP/Contents/Info.plist")
[ "$PLIST_VER" = "$VER" ] || { echo "Info.plist ghi $PLIST_VER, mong đợi $VER"; exit 1; }
echo "✓ cài từ $(basename "$DMG"): chữ ký ad-hoc hợp lệ, $GOT, phiên bản $PLIST_VER"

(cd "$ROOT/src/desktop" && node "$ROOT/packaging/smoke-test.cjs" "$BIN" "$VER")

rm -rf "$APP"
[ ! -e "$BIN" ] || { echo "Gỡ (xoá .app) chưa xong"; exit 1; }
echo "✓ gỡ: xoá ứng dụng"
