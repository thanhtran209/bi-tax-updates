# Bi Tax v2.1.3 Legacy — 25/12/2026 (chờ chạy SQL 003, pilot Windows & duyệt merge)

Bản tự cập nhật cho bộ cài Windows cũ (unpacked, không `manifest.key`). Giữ nguyên `%LOCALAPPDATA%\BiTax\ext` và không gỡ extension; Chrome giữ ID dựa vào đường dẫn và cấu hình theo ID. Kênh CRX (`bi-tax.crx`, `updates.xml`) vẫn độc lập ở `v2.0.0`.

- ZIP: [bi-tax-v2.1.3-legacy.zip](bi-tax-v2.1.3-legacy.zip)
- SHA-256: `baebf4ea2b0c23177ea8448ecf3893e403ea1206968e3130684d1f4ac5fafe59`
- Trạng thái: **chờ chủ dự án chạy `supabase/003_client_telemetry.sql`, pilot Windows & duyệt merge** (chưa đẩy lên `main`).

## Thay đổi chính
1. **Heartbeat giám sát nâng cấp P0 tối thiểu (`background.js`, `popup.js`)**:
   - Tạo `installation_id` UUIDv4 ngẫu nhiên ổn định trong `chrome.storage.local` (`bi_install_id_v1`) — không dùng fingerprint phần cứng.
   - Gửi `POST /api/bi-auth?op=heartbeat` bất đồng bộ, tối đa 1 lần / 4 giờ (hoặc khi có bản cập nhật mới / đăng nhập / cài đặt), **chỉ chứa** `installation_id`, `version`, `channel`, `check_result`. Không gửi dữ liệu thuế, URL hay secret.
   - **Không bao giờ** gọi heartbeat trên luồng `SOLVE_CAPTCHA` / `op=ocr` và luôn nuốt lỗi im lặng nếu backend/mạng chưa sẵn sàng.
2. **Thu gọn giao diện popup (`popup.html`, `popup.js`)**: bỏ dòng email rời và chữ `"Được cấp quyền"`, hiển thị trực tiếp **email đăng nhập bên trong ô trạng thái màu xanh/đỏ** (tooltip xem đầy đủ trạng thái); thu hẹp còn `376px`, giảm padding/gap, ẩn `.status` rỗng và đặt trạng thái OCR cùng dòng với nút `Kiểm tra kết nối` để không cần cuộn dọc.
3. **Đồng bộ phiên bản `2.1.3`** (theo `03_Bi_Tax/OPERATIONS.md`): `manifest.json`, `popup.html`, fallback JS trong `popup.js`, `content.js`, `lib/bitax_theme.js`, `portals/{dvc,etax,hddt,ncc}_downloader.js`, `portals/efy_bridge_iso.js`, `README.txt`, `README.md`, `HUONG_DAN_CAP_NHAT.txt`.

## Lưu ý vận hành & rollback
- Lịch đồng bộ hiện có: mỗi 4 giờ và lúc khởi động Windows. Reload tiện ích hoặc khởi động lại trình duyệt sau khi tải.
- Không dùng kênh này để cập nhật bản có `manifest.key` hoặc CRX đã ký.
- Rollback: bản `v2.1.2 Legacy` đã nghiệm thu vẫn nguyên vẹn tại commit `b3398f1dc4421f20083983991fa51467fe64507f` và thư mục `releases/v2.1.2-legacy/`.
