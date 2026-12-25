# Bi Tax v2.1.2 Legacy — 25/12/2026 (chờ chủ dự án pilot Windows & duyệt merge)

Bản tự cập nhật cho bộ cài Windows cũ (unpacked, không `manifest.key`). Giữ nguyên `%LOCALAPPDATA%\BiTax\ext` và không gỡ extension; Chrome giữ ID dựa vào đường dẫn và cấu hình theo ID. Kênh CRX (`bi-tax.crx`, `updates.xml`) vẫn độc lập ở `v2.0.0`.

- ZIP: [bi-tax-v2.1.2-legacy.zip](bi-tax-v2.1.2-legacy.zip)
- SHA-256: `f87b67d6bc3b0ebb299c2864dd56a28c09b07b7ba8fed5195cb0faca36048fc0`
- Trạng thái: **chờ chủ dự án pilot Windows & duyệt merge** (chưa phát hành lên nhánh `main`).

## Thay đổi chính
1. **Nhận diện captcha tức thì + sửa bỏ sót modal `Đăng nhập` + cache kiểm tra quyền 20 phút (Phương án 1)**:
   - `content.js`: bỏ ngủ cứng `600ms` lúc mở trang (pre-warm quyền và thử đọc ngay); thay debounce `450ms` bằng throttle `80ms`; cập nhật lại chữ ký ảnh sau khi ảnh tải xong. **Sửa lỗi bỏ sót captcha trong modal `Đăng nhập` trên `hoadondientu.gdt.gov.vn`**: xếp hàng kiểm tra lại (`pendingRecheck`) nếu modal mở đúng lúc captcha nền đang đọc; theo dõi `lastSolvedInput` để tách biệt input modal với input nền; mở rộng selector modal và fallback nhãn `span`/`div` ngắn trong modal.
   - `background.js` & `lib/bi-auth-gate.js`: khôi phục luồng `v2.1.1` ổn định, lưu cache trạng thái `approved` **20 phút** trong **`chrome.storage.session`** (chỉ trong Service Worker) để không mất khi Service Worker ngủ sau 30 giây. Tự xóa cache khi đăng xuất, bấm kiểm tra quyền, hoặc khi `op=ocr` trả `401`/`403` (server vẫn xác thực đầy đủ mỗi lượt OCR).
2. **Gọn giao diện header popup**: đặt badge phiên bản cạnh logo Bi Tax; đưa email, ô trạng thái (xanh lá khi được cấp quyền / đỏ cho các trạng thái khác), nút tròn cam kiểm tra quyền (icon vòng xoáy) và nút tròn đỏ đăng xuất lên thanh header. Thẻ đăng nhập chỉ hiển thị khi chưa được cấp quyền.
3. **Đồng bộ số phiên bản động**: thay các chuỗi `v2.0.0` / `v2.0.1` viết cứng trong file xuất báo cáo (`dvc_downloader.js`, `etax_downloader.js`, `hddt_downloader.js`, `ncc_downloader.js`), banner EFY, tiêu đề bảng tải, `content.js` và `lib/bitax_theme.js` bằng `chrome.runtime.getManifest().version`; cập nhật `README.txt`.

## Lưu ý vận hành & rollback
- Lịch đồng bộ hiện có: mỗi 4 giờ và lúc khởi động Windows. Reload tiện ích hoặc khởi động lại trình duyệt sau khi tải.
- Không dùng kênh này để cập nhật bản có `manifest.key` hoặc CRX đã ký.
- Không xóa extension, hồ sơ Chrome hoặc hồ sơ thuế tải về.
- Rollback: mã nguồn phát hành trước (`v2.1.1 Legacy`) vẫn ở commit `f57b0ab277a00de107d43360f49963cca26b256d`. Không tự hạ cấp nếu chưa sao lưu.
