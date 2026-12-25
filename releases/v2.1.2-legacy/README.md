# Bi Tax v2.1.2 Legacy — 25/12/2026 (chờ chủ dự án pilot Windows & duyệt merge)

Bản tự cập nhật cho bộ cài Windows cũ (unpacked, không `manifest.key`). Giữ nguyên `%LOCALAPPDATA%\BiTax\ext` và không gỡ extension; Chrome giữ ID dựa vào đường dẫn và cấu hình theo ID. Kênh CRX (`bi-tax.crx`, `updates.xml`) vẫn độc lập ở `v2.0.0`.

- ZIP: [bi-tax-v2.1.2-legacy.zip](bi-tax-v2.1.2-legacy.zip)
- SHA-256: `ba7420793d7822e13afb6ecc352cc789b13979ba7904cea67fa319015a150c57`
- Trạng thái: **chờ chủ dự án pilot Windows & duyệt merge** (chưa phát hành lên nhánh `main`).

## Thay đổi chính
1. **Nhận diện captcha tức thì + cache kiểm tra quyền 20 phút (Phương án 1)**:
   - `content.js`: bỏ ngủ cứng `600ms` lúc mở trang (pre-warm quyền và thử đọc ngay); thay debounce `450ms` dễ bị reset bởi DOM động bằng throttle `80ms`; cập nhật lại chữ ký ảnh sau khi ảnh tải xong để không đọc lặp 2 lần.
   - `background.js` & `lib/bi-auth-gate.js`: khôi phục luồng `v2.1.1` ổn định, lưu cache trạng thái `approved` **20 phút** trong **`chrome.storage.session`** (chỉ trong Service Worker) để không mất khi Service Worker ngủ sau 30 giây. Tự xóa cache khi đăng xuất, bấm kiểm tra quyền, hoặc khi `op=ocr` trả `401`/`403` (server vẫn xác thực đầy đủ mỗi lượt OCR).
2. **Gọn giao diện header popup**: đặt badge phiên bản cạnh logo Bi Tax; đưa email, ô trạng thái (xanh lá khi được cấp quyền / đỏ cho các trạng thái khác), nút tròn cam kiểm tra quyền (icon vòng xoáy) và nút tròn đỏ đăng xuất lên thanh header. Thẻ đăng nhập chỉ hiển thị khi chưa được cấp quyền.
3. **Đồng bộ số phiên bản động**: thay các chuỗi `v2.0.0` / `v2.0.1` viết cứng trong file xuất báo cáo (`dvc_downloader.js`, `etax_downloader.js`, `hddt_downloader.js`, `ncc_downloader.js`), banner EFY, tiêu đề bảng tải, `content.js` và `lib/bitax_theme.js` bằng `chrome.runtime.getManifest().version`; cập nhật `README.txt`.

## Lưu ý vận hành & rollback
- Lịch đồng bộ hiện có: mỗi 4 giờ và lúc khởi động Windows. Reload tiện ích hoặc khởi động lại trình duyệt sau khi tải.
- Không dùng kênh này để cập nhật bản có `manifest.key` hoặc CRX đã ký.
- Không xóa extension, hồ sơ Chrome hoặc hồ sơ thuế tải về.
- Rollback: mã nguồn phát hành trước (`v2.1.1 Legacy`) vẫn ở commit `f57b0ab277a00de107d43360f49963cca26b256d`. Không tự hạ cấp nếu chưa sao lưu.
