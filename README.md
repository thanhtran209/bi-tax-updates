# Bi Tax — Kênh Cập Nhật Online (Chrome & Microsoft Edge)

- **Phiên bản hiện tại**: `v2.1.2` (Legacy ZIP tự cập nhật) · Kênh CRX độc lập: `v2.0.0`
- **Extension ID cố định**: `famkjhelndccjlikdlofbdbncikkfdfc`
- **Update Manifest (`updates.xml`)**: `https://raw.githubusercontent.com/thanhtran209/bi-tax-updates/main/updates.xml`
- **Version Metadata (`version.json`)**: `https://raw.githubusercontent.com/thanhtran209/bi-tax-updates/main/version.json`

## 1. Cài đặt 1 lần cho mọi máy Windows 10/11 (Chrome & Edge — Khuyên dùng)

Áp dụng cho **mọi máy cá nhân / văn phòng nhỏ** (không cần quyền Admin, không cần join Active Directory Domain):

1. Tải và chạy **`cai_dat_bitax_online.bat`** (click đúp bình thường).
   - Tự tải bản mới nhất, kiểm tra mã băm SHA-256, giải nén sẵn vào `%LOCALAPPDATA%\BiTax\ext`.
   - Đăng ký tác vụ ngầm tự kiểm tra & đồng bộ bản mới mỗi 4 giờ và khi mở máy.
   - Tự copy đường dẫn `%LOCALAPPDATA%\BiTax\ext` vào Clipboard.
2. Nạp **1 lần duy nhất** vào Chrome hoặc Edge:
   - Mở `chrome://extensions` (hoặc `edge://extensions`)
   - Bật **Developer mode** → bấm **Load unpacked** → `Ctrl+V` → Enter → **Select Folder**.
3. **Từ các bản v2.0.1, v2.1.0... về sau**: máy tự đồng bộ ngầm về đúng thư mục đó. Khi có bản mới, bấm nút **Tải lại** ngay trong popup Bi Tax hoặc mở lại trình duyệt — không bao giờ cần tải ZIP hay giải nén lại.

- Cập nhật ép ngay lập tức (không đợi 4 giờ): chạy `%LOCALAPPDATA%\BiTax\cap_nhat_bitax_ngay.bat`.
- Gỡ bỏ: chạy `go_bo_bitax_online.bat`.

## 2. Cài đặt Enterprise Policy (Máy công ty đã join Active Directory Domain)

- Click chuột phải vào **`cai_dat_bitax_enterprise.bat`** → **Run as administrator** (nạp `cai_dat_bitax_enterprise_chrome_edge.reg` cho cả Chrome và Edge).
- Khởi động lại Chrome/Edge và kiểm tra tại `chrome://policy` hoặc `edge://policy`.
- Gỡ bỏ: chạy `go_cai_dat_bitax_enterprise_chrome_edge.reg` với quyền Administrator.

## 3. Lưu ý bảo mật

- Repo này **chỉ chứa** các gói phát hành công khai (`bi-tax.crx`, `bi-tax-latest.zip`, `updates.xml`, `version.json`, script cài đặt).
- Khóa ký riêng `bitax.pem` được chặn bởi `.gitignore` và **tuyệt đối không** đẩy lên GitHub.
