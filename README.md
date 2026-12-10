# TAKI ONE NOTE — bản cài đặt

Ghi chú, bảng trắng Freeform, Mind Map và cơ sở dữ liệu nằm chung một chỗ. Chụp màn hình xong, ảnh vào ngay đoạn bạn đang viết; ý trong ghi chú kéo sang Freeform hay Mind Map, rồi thành việc cần làm mà vẫn nhớ nó sinh ra từ đâu.

Mọi thứ nằm trên máy bạn: không cần tài khoản, mất mạng vẫn dùng bình thường.

![Trang ghi chú](anh/02-trang-soan-thao.jpg)

## ⬇️ Tải về

**[Tải bản mới nhất](https://github.com/TakiAcademy-AI/taki-one-note-releases/releases/latest)**, rồi chọn tệp ở mục **Assets**:

| Máy | Tệp |
|---|---|
| Windows 10/11 (64-bit) | `TAKI-ONE-NOTE-Setup-<phiên bản>-x64.exe` |
| macOS, máy chip Apple (M1 trở lên) | `TAKI-ONE-NOTE-<phiên bản>-macOS-arm64.dmg` |
| macOS, máy Intel | `TAKI-ONE-NOTE-<phiên bản>-macOS-x64.dmg` |
| Ubuntu, Debian, Linux Mint | `taki-one-note-desktop_<phiên bản>_amd64.deb` |
| Các bản Linux khác | `TAKI-ONE-NOTE-<phiên bản>-x86_64.AppImage` |

Không biết máy Mac dùng chip gì: menu Apple → **About This Mac**, dòng **Chip** ghi "Apple M…" thì tải bản arm64, ghi "Intel" thì tải bản x64.

## Làm được gì

- **Ghi chú dạng khối**: gõ `/` để chèn tiêu đề, checklist, bảng, code, công thức, ảnh, tệp; gõ Markdown quen tay (`#`, `-`, `[]`); viết `[[Tên trang]]` để nối các trang với nhau. Bình luận ngay cạnh từng đoạn, xem lại và khôi phục bản cũ khi lỡ tay.
- **Chụp màn hình vào đúng chỗ đang viết**: chụp vùng, cửa sổ, toàn màn hình, hoặc chụp cuộn cả trang dài thành một ảnh. Vẽ mũi tên, đánh số bước, che thông tin nhạy cảm trước khi chèn. Phím tắt chụp dùng được cả khi ứng dụng đang chạy nền.
- **Đọc chữ trong ảnh (OCR) tiếng Việt và tiếng Anh** ngay trên máy, nên tìm kiếm ra cả chữ nằm trong ảnh chụp.
- **Quét giấy tờ**: tự tìm mép tờ giấy, nắn thẳng ảnh chụp nghiêng, gộp nhiều trang thành một tệp PDF.
- **Freeform và Mind Map**: sticky, hình, đường nối, khung để trình chiếu; Mind Map có 4 kiểu bố cục, xuất ra PNG, PDF, Markdown, OPML.
- **Cơ sở dữ liệu**: cùng một bảng xem dạng bảng, Kanban, lịch, timeline hay thư viện; có công thức, quan hệ, bộ lọc; nhập CSV, xuất CSV và Excel.
- **Việc của tôi, Inbox, tìm kiếm**: việc xếp theo hạn và có nhắc hạn; gõ có dấu hay không dấu đều tìm ra.
- **Nhập, xuất, sao lưu**: Word (.docx), Excel (.xlsx), PDF, Markdown, HTML, CSV, gói xuất của Notion; sao lưu cả workspace và phục hồi khi cần.
- Giao diện tiếng Việt và tiếng Anh, có chế độ tối.

## Ảnh chụp ứng dụng

| | |
|---|---|
| [![Trang chủ](anh/01-trang-chu.jpg)](anh/01-trang-chu.jpg) **Trang chủ**: tài liệu gần đây, việc sắp đến hạn, nút chụp nhanh | [![Chụp màn hình](anh/14-menu-chup.jpg)](anh/14-menu-chup.jpg) **Chụp màn hình**: vùng, cửa sổ, toàn màn hình, chụp cuộn |
| [![Freeform](anh/04-freeform.jpg)](anh/04-freeform.jpg) **Freeform**: sticky, đường nối, thẻ việc | [![Mind Map](anh/05-mind-map.jpg)](anh/05-mind-map.jpg) **Mind Map** có khung nhóm các nhánh |
| [![Cơ sở dữ liệu dạng Kanban](anh/07-csdl-kanban.jpg)](anh/07-csdl-kanban.jpg) **Cơ sở dữ liệu** dạng Kanban | [![Tìm kiếm không dấu](anh/10-tim-kiem-khong-dau.jpg)](anh/10-tim-kiem-khong-dau.jpg) **Tìm kiếm** gõ không dấu vẫn ra |
| [![Quét giấy tờ](anh/15-quet-phat-hien-mep.jpg)](anh/15-quet-phat-hien-mep.jpg) **Quét giấy tờ**: tự tìm mép, nắn thẳng | |

Ảnh chụp với dữ liệu mẫu có sẵn khi mở ứng dụng lần đầu.

## Lần đầu mở ứng dụng

Ứng dụng mở sẵn workspace mẫu **TAKI Academy** với trang, board, mind map và người dùng giả lập để bạn bấm thử mọi thứ. Khi muốn ghi chú của riêng mình: bấm tên workspace ở góc trên bên trái → **Tạo hoặc tham gia workspace** → **Bắt đầu**, đặt tên, chọn **Cá nhân** rồi bấm **Tạo workspace**.

## Cài đặt trên Windows

1. Mở tệp `TAKI-ONE-NOTE-Setup-<phiên bản>-x64.exe`.
2. Bộ cài chưa ký số nên Windows hiện "Windows protected your PC": bấm **More info** rồi **Run anyway**.
3. Chọn cài cho riêng bạn (không cần quyền quản trị) hoặc cho mọi người dùng máy này, chọn thư mục cài rồi làm theo các bước còn lại.

Gỡ cài đặt: **Settings → Apps → Installed apps → TAKI ONE NOTE → Uninstall**. Ghi chú của bạn vẫn được giữ lại.

## Cài đặt trên macOS

1. Mở tệp `.dmg` vừa tải, kéo **TAKI ONE NOTE** vào thư mục **Applications**.
2. Lần đầu mở: chuột phải vào **TAKI ONE NOTE** trong Applications → **Open**, rồi bấm **Open** lần nữa. Bản cài chưa được Apple ký nên macOS hỏi xác nhận một lần.
3. Nếu macOS vẫn chặn (macOS 15 trở lên thường như vậy): vào **System Settings → Privacy & Security**, kéo xuống, bấm **Open Anyway**.

Để chụp màn hình, macOS cần bạn cho phép một lần: **System Settings → Privacy & Security → Screen Recording**, bật **TAKI ONE NOTE** rồi mở lại ứng dụng. Sau khi cài bản mới có thể phải bật lại.

Phím tắt chụp mặc định trên Mac là `⌘ ⇧ 4`, trùng với phím chụp có sẵn của macOS. Muốn đổi: **Cài đặt → Chụp màn hình và quyền → Phím tắt chụp**.

## Cài đặt trên Linux

- Ubuntu, Debian, Linux Mint: `sudo apt install ./taki-one-note-desktop_<phiên bản>_amd64.deb`, rồi mở **TAKI ONE NOTE** từ menu ứng dụng. Gỡ: `sudo apt remove taki-one-note-desktop`.
- Bản Linux khác: cho phép chạy tệp AppImage (`chmod +x TAKI-ONE-NOTE-*.AppImage`) rồi mở nó. Máy báo thiếu FUSE thì cài `libfuse2` (Ubuntu 22.04) hoặc `libfuse2t64` (Ubuntu 24.04).
- Ubuntu 24.04 trở lên chặn sandbox của AppImage: nên dùng bản `.deb`; vẫn muốn dùng AppImage thì mở bằng lệnh `./TAKI-ONE-NOTE-<phiên bản>-x86_64.AppImage --no-sandbox`.
- Chạy được trên Ubuntu 22.04 trở lên và các bản tương đương. Chụp màn hình chạy ổn nhất trên phiên X11 (Ubuntu on Xorg); trên Wayland máy cần có `xdg-desktop-portal`.

Phím tắt chụp mặc định trên Windows và Linux là `Ctrl + Shift + 4`. Trùng với ứng dụng khác thì TAKI ONE NOTE báo để bạn đổi phím khác.

## Dùng một mình hay cả nhóm

Bản cài này đủ để dùng một mình: ghi chú, chụp màn hình, OCR, quét giấy tờ và các gợi ý AI mặc định (tóm tắt, trích việc từ biên bản họp, gợi ý thẻ) đều xử lý ngay trên máy.

Đồng bộ giữa nhiều người, cùng sửa một trang theo thời gian thực, thông báo qua email và AI qua Claude cần máy chủ đồng bộ riêng của nhóm (nhập địa chỉ ở **Đồng bộ → URL dịch vụ**). Bản cài không kèm máy chủ này; khi chưa có máy chủ, dữ liệu chỉ nằm trên máy bạn.

## Riêng tư

- Ghi chú, ảnh và tệp đính kèm nằm trong thư mục dữ liệu của ứng dụng: `%APPDATA%\taki-one-note-desktop` (Windows), `~/Library/Application Support/taki-one-note-desktop` (macOS), `~/.config/taki-one-note-desktop` (Linux). Muốn để chỗ khác: **Cài đặt → Dữ liệu trên máy**.
- Ứng dụng không gửi ghi chú hay tệp của bạn đi đâu, trừ khi bạn tự nhập địa chỉ máy chủ đồng bộ.
- Có thể khoá ứng dụng bằng mã PIN, mã hoá toàn bộ dữ liệu trên máy (AES-256-GCM) và bật xác thực 2 lớp bằng ứng dụng như Google Authenticator.
- Gỡ cài hay cài bản mới đè lên đều giữ nguyên dữ liệu.

## Kiểm tra tệp tải về

Mỗi bản phát hành kèm tệp `SHA256SUMS.txt`. Trên Windows, mở PowerShell ở thư mục chứa tệp vừa tải rồi chạy:

```powershell
Get-FileHash .\TAKI-ONE-NOTE-Setup-0.1.1-x64.exe -Algorithm SHA256
```

Trên macOS, Linux: `shasum -a 256 <tên tệp>`. Kết quả phải trùng với dòng tương ứng trong `SHA256SUMS.txt`.

## Thành phần bên thứ ba

Ứng dụng dựng trên Electron (MIT, kèm Chromium và Node.js; giấy phép đầy đủ nằm trong bản cài, tệp `LICENSE.electron.txt` và `LICENSES.chromium.html`). Ngoài ra dùng React (MIT), pdf.js (Apache-2.0) để đọc PDF, tesseract.js cùng dữ liệu ngôn ngữ Tesseract tiếng Việt và tiếng Anh (Apache-2.0) để đọc chữ trong ảnh, và qrcode (MIT).
