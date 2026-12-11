#!/bin/bash
# Bước chung cho mọi nền tảng: dựng giao diện web của TAKI ONE NOTE (bản desktop nạp đúng bản này)
# rồi cài Electron + electron-builder trong src/desktop.
#   bash packaging/build-web.sh        (chạy ở gốc repo bản cài, mã nguồn đã lấy vào src/)
# Ghi VER (phiên bản trong src/desktop/package.json, cũng là phiên bản ứng dụng báo ra) vào $GITHUB_ENV.
# Log để gọn vì repo bản cài là public: không in nội dung mã nguồn.
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
cd src

VER=$(node -p "require('./desktop/package.json').version")
echo "Phiên bản ứng dụng: $VER"
if [ -n "${GITHUB_ENV:-}" ]; then echo "VER=$VER" >> "$GITHUB_ENV"; fi
if [ -n "${RELEASE_TAG:-}" ] && [ "$RELEASE_TAG" != "v$VER" ]; then
  echo "::warning::release_tag $RELEASE_TAG khác phiên bản ứng dụng v$VER"
fi
# Ghi chú phát hành cho người dùng: bước đính vào bản phát hành lấy tệp này làm nội dung trang phát hành
[ -s "docs/phat-hanh/$VER.md" ] || echo "::warning::Chưa có ghi chú phát hành docs/phat-hanh/$VER.md trong mã nguồn"

case "$(uname -s)" in
  MINGW*|MSYS*|CYGWIN*) node "$HERE/fix-ocr-script-path.mjs" scripts/copy-ocr-assets.mjs ;;
esac

export npm_config_audit=false npm_config_fund=false npm_config_update_notifier=false
# postinstall chép worker, lõi WASM và dữ liệu tiếng Việt/Anh của OCR vào public/ocr
npm ci --loglevel=error
# build = tsc --noEmit && vite build; tham số sau "--" nối vào vite build (chỉ in lỗi, không liệt kê tệp nguồn)
npm run build --silent -- --logLevel error

# OCR phải chạy offline trong bản cài: kiểm tài nguyên đã vào dist/ (electron-builder chép dist/ thành resources/web)
for f in dist/index.html dist/ocr/worker.min.js dist/ocr/lang/vie.traineddata.gz dist/ocr/lang/eng.traineddata.gz; do
  [ -s "$f" ] || { echo "Thiếu $f sau khi dựng"; exit 1; }
done
ls dist/ocr | grep -q '^tesseract-core.*\.wasm' || { echo "Thiếu lõi WASM của OCR trong dist/ocr"; exit 1; }
echo "Đã dựng giao diện web: $(du -sh dist | cut -f1)"

cd desktop
npm ci --loglevel=error
echo "Electron $(node -p "require('electron/package.json').version"), electron-builder $(node -p "require('electron-builder/package.json').version")"
