# Mở source engine V16.5 tại đây

Source menu cấp cao: **menu/engine_source/**. Bắt đầu đọc README_VI.md trong đó.

1. Sửa logic ở menu/engine_source/nvhmod/ — app, engine, features, UI và runtime.
2. Chạy `python3 menu/engine_source/build.py`.
3. Upload menu/engine_source/dist/NVHMOD_MENU_SOURCE.lua lên web **Lua menu**; server biên dịch và lưu phiên bản.
4. Chọn phiên bản cần test và đăng nhập lại bằng bộ nạp CHANNEL_V15.

25 module này là bản viết lại có tên hàm/biến theo vai trò, không dùng lõi nhị phân hay VM của bản cũ. V16.5 sửa kiểu màu chữ SlateColor, đo chữ theo ô, kéo nội dung/thanh cuộn, căn theo toàn bộ viewport và chia nhỏ việc dựng UI/PNG/quét metadata. Giữ bộ ảnh cyber, logo và sửa renderer của V16.2. Đã kiểm tra mô phỏng và bộ nạp; chưa test trực tiếp trên điện thoại. README của engine nêu giới hạn API phụ thuộc bản game.

SDK đăng nhập và adapter: lua/. Worker/compiler/backend: src/, compiler/, migrations/. Web quản trị: public/. Khóa riêng và mật khẩu production không có trong ZIP.

Những file menu/core.lua (assembly), menu/editable/menu.lua (dịch theo lệnh), menu/reading/ và client-base/ được giữ để tham chiếu mốc cũ/rollback. Chúng không phải đầu vào của engine mới. Xem TEST_REPORT.json về bản V16.5 trên server; các phiên bản cũ vẫn giữ để quay lại.
