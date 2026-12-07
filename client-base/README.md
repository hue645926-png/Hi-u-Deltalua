# Đầu vào client V1

`core.custom.luac` là lõi NVHMOD V1 từ bản sửa bố cục đã có. Công cụ giữ nguyên các lệnh, xóa debug rồi mã hóa thành runtime `31`. Mã nguồn SDK, màn hình key và adapter mới ở `../lua/`.

`game.hex` là logic game nhúng, giữ nguyên từng byte. SHA-256: `97eed0ab568b69acd6accf46372886b34d6688069d9786cc27ff193a5bbd2c6c`.

Khi build, `welcome.json` thay đúng hai hằng chuỗi trong cửa sổ chào khởi động: lời chào và nút tiếp tục. Bản tham chiếu `game.hex` giữ nguyên; mọi lệnh, callback và dữ liệu còn lại của chunk không thay đổi. Có thể sửa chữ tại `welcome.json` rồi chạy `rebuild-login.py` trên release đang dùng, không cần tạo lại gói mã hóa `31` hay đăng ký release mới.

`EntranceFlow.template.lua` là wrapper khởi động, được build lại cùng module `0`. Không chép trực tiếp file template vào game.

Build mặc định đóng gói bytecode `0`, `30` và wrapper bằng lớp che chuỗi cục bộ. Lớp này không thay đổi lệnh của bytecode bên trong và không thay thế mã hóa cấp phép của `31`. Chi tiết và giới hạn trong phần STATIC_PACK_V1 của README chính.

Toàn bộ core hiện có thêm bản Lua text theo lệnh tại ../menu/core.lua, bản đọc giải biên dịch và source GUI/launcher. Xem ../menu/README_VI.md. Công cụ build-menu-source.py dựng lại được đúng core/bundle hiện tại từ các file text và asset, không cần lấy mã lệnh từ core.custom.luac; file binary này chỉ còn dùng làm bản đối chiếu khi --verify.
