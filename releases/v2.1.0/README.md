# Bi Tax v2.1.0 — phiên bản chính thức (24/12/2026)

- [Tải ZIP v2.1.0](https://raw.githubusercontent.com/thanhtran209/bi-tax-updates/main/releases/v2.1.0/bi-tax-v2.1.0.zip)
- [Tải CRX đã ký](https://raw.githubusercontent.com/thanhtran209/bi-tax-updates/main/releases/v2.1.0/bi-tax-v2.1.0.crx)
- [Mã SHA-256 và ID tiện ích](version.json)

Bản mới đăng nhập Google, yêu cầu cấp quyền theo tài khoản và sử dụng OCR qua backend Bi Tools. Người dùng chưa có quyền cần gửi yêu cầu duyệt. Trang riêng tư: https://bitool.vercel.app/privacy

## Cài đặt an toàn trên Windows

1. Giải nén ZIP vào thư mục **mới**, ngoài `%LOCALAPPDATA%\BiTax\ext` (ví dụ `%LOCALAPPDATA%\BiTax-v2\ext`). Không ghi đè thư mục cũ.
2. Mở Chrome `chrome://extensions` hoặc Edge `edge://extensions`. Ghi lại ID và các tùy chọn của Bi Tax cũ. Không xóa tiện ích cũ; sao lưu hồ sơ trình duyệt khi trình duyệt đã tắt nếu cần.
3. Tắt bản cũ để tránh hai tiện ích cùng xử lý trang thuế. Bật chế độ nhà phát triển, chọn Tải tiện ích đã giải nén và chọn thư mục v2.1.0. Nếu trình duyệt báo trùng ID, không gỡ bản cũ để xử lý lỗi; kiểm tra lại ID và thử trong hồ sơ riêng trước.
4. ID v2.1.0: `famkjhelndccjlikdlofbdbncikkfdfc`. Nếu ID cũ khác, Chrome lưu dữ liệu ở hai vùng riêng biệt. Chép lại các tùy chọn cá nhân qua UI hoặc hướng dẫn dưới đây. Không xóa bản cũ cho đến khi xác nhận mọi thiết lập và hồ sơ tải về đều đúng.
5. Đăng nhập Google, chờ quản trị viên phê duyệt, kiểm tra OCR và tải hồ sơ.
6. CRX dành cho môi trường Chrome/Edge cho phép bộ cài ngoài kho theo chính sách phù hợp. Không chỉnh bảo mật trình duyệt để ép cài.

## Chuyển cấu hình khi đổi ID

Ghi lại các tùy chọn tự động nhận dạng, viết hoa, lưu tệp, mô hình/fallback (nếu là admin). Người có kinh nghiệm có thể dùng DevTools của service worker của **chính Bi Tax cũ** để sao lưu đúng các tùy chọn không chứa bí mật:

```js
copy(await chrome.storage.local.get(['model','autoSolve','autoFallback','forceUppercase','delayMs','useOcrServer','saveAs']))
```

Lưu kết quả trên máy cá nhân. Đối chiếu và nhập lại các tùy chọn qua giao diện hoặc service worker Bi Tax mới, chỉ dùng các khóa liệt kê trên. Không chuyển key OCR, mật khẩu hoặc token. Gemini key riêng phải được admin nhập lại nếu cần. Tệp hồ sơ thuế đã tải về không thuộc vùng cấu hình extension, không xóa hay di chuyển chúng.

## Cập nhật và khôi phục

- Đây là kênh phát hành riêng, chưa tự động ghi đè bản cũ. Bộ cài và version.json ở thư mục gốc vẫn giữ nguyên để người dùng hiện tại không bị đổi ID ngoài ý muốn.
- Không dùng bộ cập nhật tự động cũ để ghi đè thư mục v2.1.0.
- Nếu gặp lỗi, tắt phiên bản mới, giữ mọi thư mục và cấu hình cũ, báo quản trị viên.
- Chuyển đổi tự động toàn bộ người dùng cũ là một bước độc lập, chỉ thực hiện sau khi kiểm chứng di chuyển cấu hình. Cho đến lúc đó, đường OCR trực tiếp của phiên bản cũ chưa được khóa hoàn toàn.
