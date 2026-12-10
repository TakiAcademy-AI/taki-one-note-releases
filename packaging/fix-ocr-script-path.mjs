// Vá lỗi của mã nguồn khi dựng trên Windows (chỉ sửa bản sao trong máy build, không đụng repo nguồn).
// scripts/copy-ocr-assets.mjs lấy thư mục bằng new URL(import.meta.url).pathname: trên Windows ra "/D:/a/...",
// path.resolve biến thành "D:\D:\a\..." nên mkdir lỗi và npm ci dừng ở bước postinstall.
// Đổi sang fileURLToPath (đúng trên mọi hệ). Mã nguồn đã sửa thì không làm gì.
//   node fix-ocr-script-path.mjs <đường dẫn tới scripts/copy-ocr-assets.mjs>
import fs from 'node:fs';

const file = process.argv[2];
if (!file) { console.error('Dùng: node fix-ocr-script-path.mjs <copy-ocr-assets.mjs>'); process.exit(2); }
const BAD = 'new URL(import.meta.url).pathname';
const src = fs.readFileSync(file, 'utf8');
if (!src.includes(BAD)) { console.log('copy-ocr-assets.mjs: không cần vá'); process.exit(0); }
const out = "import { fileURLToPath as takiFileURLToPath } from 'node:url';\n" + src.replaceAll(BAD, 'takiFileURLToPath(import.meta.url)');
fs.writeFileSync(file, out);
console.log('copy-ocr-assets.mjs: đã vá đường dẫn cho Windows');
