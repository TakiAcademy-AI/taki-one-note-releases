// Chạy thử bản TAKI ONE NOTE đã cài / đã đóng gói bằng Playwright (Electron):
//   mở cửa sổ → giao diện nạp qua taki:// → cầu nối desktop đúng phiên bản, không lộ Node → tài nguyên OCR offline có trong gói
//   → ghi dữ liệu, đóng rồi mở lại vẫn còn.
// Dữ liệu thử nằm ở thư mục tạm riêng. Log chỉ ghi kết quả, không in nội dung ứng dụng (repo bản cài là public).
//   node smoke-test.cjs <tệp chạy của ứng dụng> <phiên bản mong đợi> [tham số thêm cho Electron...]
// Chạy trong thư mục có node_modules/playwright (src/desktop của mã nguồn).
'use strict';
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');

const [, , bin, version, ...extraArgs] = process.argv;
if (!bin || !version) { console.error('Dùng: node smoke-test.cjs <tệp chạy> <phiên bản> [tham số...]'); process.exit(2); }
if (!fs.existsSync(bin)) { console.error('✗ Không thấy tệp chạy: ' + bin); process.exit(1); }
const { _electron } = require(require.resolve('playwright', { paths: [process.cwd()] }));

const userData = fs.mkdtempSync(path.join(os.tmpdir(), 'taki-note-smoke-'));
const env = { ...process.env, TAKI_NOTE_USER_DATA: userData };
const pageErrors = [];
const assert = (ok, msg) => { if (!ok) throw new Error(msg); };

async function open() {
  const app = await _electron.launch({ executablePath: bin, args: extraArgs, env, timeout: 120000 });
  const win = await app.firstWindow({ timeout: 120000 });
  win.on('pageerror', (e) => pageErrors.push(String(e && e.message ? e.message : e).slice(0, 200)));
  await win.waitForSelector('.app', { timeout: 120000 });
  return { app, win };
}

async function close(app) {
  const proc = app.process();
  await Promise.race([app.close(), new Promise((r) => setTimeout(r, 20000))]).catch(() => {});
  if (proc && proc.exitCode === null) { try { proc.kill(); } catch { /* đã thoát */ } }
}

(async () => {
  let { app, win } = await open();
  try {
    assert(win.url().startsWith('taki://app/'), 'giao diện không nạp qua taki://');
    const info = await win.evaluate(() => (window.takiDesktop ? window.takiDesktop.info() : null));
    assert(info, 'thiếu cầu nối desktop (preload)');
    assert(info.version === version, `ứng dụng báo phiên bản ${info.version}, mong đợi ${version}`);
    assert(path.resolve(info.dataDir) === path.resolve(userData), 'thư mục dữ liệu không theo TAKI_NOTE_USER_DATA');
    assert(await win.evaluate(() => typeof window.require === 'undefined'), 'giao diện không được thấy Node');
    const name = await app.evaluate(({ app: a }) => a.getName());
    console.log(`✓ mở cửa sổ, nạp giao diện qua taki://, cầu nối desktop, phiên bản ${info.version} (${info.platform}, tên ứng dụng "${name}")`);

    // Giao thức taki:// trả index.html khi thiếu tệp, nên kiểm kích thước thay vì mã HTTP
    const sizes = await win.evaluate(async () => {
      const out = {};
      for (const f of ['ocr/worker.min.js', 'ocr/lang/vie.traineddata.gz', 'ocr/lang/eng.traineddata.gz']) {
        const r = await fetch(f);
        out[f] = r.ok ? (await r.arrayBuffer()).byteLength : 0;
      }
      return out;
    });
    assert(sizes['ocr/worker.min.js'] > 20000, 'thiếu worker OCR trong gói');
    assert(sizes['ocr/lang/vie.traineddata.gz'] > 500000, 'thiếu dữ liệu OCR tiếng Việt trong gói');
    assert(sizes['ocr/lang/eng.traineddata.gz'] > 500000, 'thiếu dữ liệu OCR tiếng Anh trong gói');
    console.log('✓ tài nguyên OCR offline có trong gói');

    const marker = 'Kiểm thử bản cài ' + Date.now();
    const id = await win.evaluate(async (m) => {
      const st = window.__taki.store;
      const page = st.list('item', (i) => i.itemType === 'page')[0];
      if (!page) return null;
      st.patch(page.id, { title: m });
      await new Promise((r) => setTimeout(r, 1500));
      await st.whenSaved();
      return page.id;
    }, marker);
    assert(id, 'không có trang nào để ghi thử');
    await close(app);
    ({ app, win } = await open());
    const title = await win.evaluate((x) => window.__taki.store.get(x).title, id);
    assert(title === marker, 'dữ liệu vừa ghi không còn sau khi mở lại');
    console.log('✓ ghi dữ liệu, đóng rồi mở lại vẫn còn');
  } finally {
    await close(app);
    try { fs.rmSync(userData, { recursive: true, force: true }); } catch { /* tệp còn bị giữ: để hệ điều hành dọn */ }
  }
  if (pageErrors.length) {
    console.log(`::warning::Giao diện có ${pageErrors.length} lỗi JavaScript khi chạy thử: ${pageErrors.slice(0, 3).join(' | ')}`);
  }
  console.log('Chạy thử: đạt');
  process.exit(0);
})().catch((e) => { console.error('✗ ' + (e && e.message ? e.message.split('\n')[0] : e)); process.exit(1); });
