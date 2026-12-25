# Bi Tax v2.1.2 Legacy — 25/12/2026 (chờ chủ dự án pilot Windows & duyệt merge)

Bản tự cập nhật cho bộ cài Windows cũ (unpacked, không `manifest.key`). Giữ nguyên `%LOCALAPPDATA%\BiTax\ext` và không gỡ extension; Chrome giữ ID dựa vào đường dẫn và cấu hình theo ID. Kênh CRX (`bi-tax.crx`, `updates.xml`) vẫn độc lập ở `v2.0.0`.

- ZIP: [bi-tax-v2.1.2-legacy.zip](bi-tax-v2.1.2-legacy.zip)
- SHA-256: `27b9789f3ef5cba2925a904de093a4cb5109d8d1352f736676288e53c87ce9f7`
- Trạng thái: **chờ chủ dự án pilot Windows & duyệt merge** (chưa phát hành lên nhánh `main`).

## Thay đổi chính
1. **Tối ưu tốc độ OCR (Lớp 2)**: bỏ 2 lượt gọi `op=status` thừa trước `op=ocr` trong `background.js`; `op=ocr` vẫn kiểm tra đầy đủ JWT, phiên, quyền `approved` và rate limit trên server. Chỉ gọi `BiAuth.status()` khi cần kiểm tra quyền admin để fallback sang Gemini.
2. **Gọn giao diện header popup**: đặt badge phiên bản cạnh logo Bi Tax; đưa email, ô trạng thái (xanh lá khi được cấp quyền / đỏ cho các trạng thái khác), nút tròn cam kiểm tra quyền (icon vòng xoáy) và nút tròn đỏ đăng xuất lên thanh header. Thẻ đăng nhập chỉ hiển thị khi chưa được cấp quyền.
3. **Đồng bộ số phiên bản động**: thay các chuỗi `v2.0.0` / `v2.0.1` viết cứng trong file xuất báo cáo (`dvc_downloader.js`, `etax_downloader.js`, `hddt_downloader.js`, `ncc_downloader.js`), banner EFY, tiêu đề bảng tải, `content.js` và `lib/bitax_theme.js` bằng `chrome.runtime.getManifest().version`; cập nhật `README.txt`.

## Lưu ý vận hành & rollback
- Lịch đồng bộ hiện có: mỗi 4 giờ và lúc khởi động Windows. Reload tiện ích hoặc khởi động lại trình duyệt sau khi tải.
- Không dùng kênh này để cập nhật bản có `manifest.key` hoặc CRX đã ký.
- Không xóa extension, hồ sơ Chrome hoặc hồ sơ thuế tải về.
- Rollback: mã nguồn phát hành trước (`v2.1.1 Legacy`) vẫn ở commit `f57b0ab277a00de107d43360f49963cca26b256d`. Không tự hạ cấp nếu chưa sao lưu.
