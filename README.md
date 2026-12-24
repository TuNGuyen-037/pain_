# Paint

Paint là bộ công cụ vẽ và chỉnh sửa ảnh chạy trực tiếp trên trình duyệt. Ứng dụng không cần cài Python, thư viện, máy chủ hay kết nối Internet; ảnh được xử lý trên thiết bị của bạn.

## Chạy ứng dụng

- **Windows:** nhấp đúp `start.bat`, hoặc mở `index.html` bằng trình duyệt.
- **Linux:** chạy `./start.sh`, hoặc mở `index.html` bằng trình duyệt. Nếu cần, cấp quyền chạy một lần bằng `chmod +x start.sh`.
- **macOS:** mở `index.html` bằng trình duyệt; `start.sh` cũng có thể dùng nếu có `open`.

Chrome, Edge, Firefox và Safari phiên bản gần đây được khuyến nghị. Không cần cài đặt gói phụ thuộc.

## Công cụ

### Bảng vẽ

- Bút, tẩy, đường thẳng, hình chữ nhật và hình elip.
- Chọn màu tùy ý, bảng màu nhanh và cỡ nét.
- Mở ảnh để tiếp tục vẽ, tối đa 20 bước hoàn tác/làm lại, xóa bản vẽ.
- Xuất bản vẽ thành PNG.
- Phím tắt: `B` bút, `E` tẩy, `L` đường thẳng, `R` hình chữ nhật, `O` hình elip; `Ctrl/Cmd+Z` hoàn tác, `Ctrl/Cmd+Y` làm lại, `Ctrl/Cmd+O` mở ảnh, `Ctrl/Cmd+S` lưu PNG.

### Chỉnh sửa ảnh

- Mở ảnh từ thiết bị, điều chỉnh độ sáng, độ tương phản và độ bão hòa.
- Đặt lại các thanh điều chỉnh hoặc xuất kết quả thành PNG.

## Tệp dự án

- `index.html`: trang khởi chạy.
- `paint.html`: bảng vẽ.
- `image-editor.html`: trình chỉnh sửa ảnh.
- `start.bat` / `start.sh`: mở trang khởi chạy bằng trình duyệt mặc định.

Các trang HTML có thể được mở độc lập. Không có dữ liệu ảnh nào được gửi lên mạng.
