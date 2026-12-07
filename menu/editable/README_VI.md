# File Lua để phát triển và tải lên server

**Đính chính về mức độ dễ đọc:** đây là Lua dịch từng lệnh, giữ làm tham chiếu. Source engine cấp cao đã viết lại nằm ở **menu/engine_source/**, gồm module có tên hàm/biến theo vai trò, build.py và hướng dẫn upload. Bản viết lại đã kiểm tra mô phỏng, chưa test trực tiếp trên điện thoại.

Sửa **menu.lua** trong thư mục này. Đây là Lua 5.3 thuần, tự chứa mọi hàm và ảnh cần thiết; biên dịch trực tiếp bằng Lua compiler. Không cần assembler, core.custom.luac, thư mục asset hoặc file reference để build file này. Không chứa blob mã chương trình dạng bytecode/base64; các chuỗi nhị phân trong phần images là PNG.

File được khôi phục từ lõi cũ nên phần logic dùng biến thanh ghi R/C/U và nhãn PC thay cho tên biến gốc đã mất. Đó là biểu thức, điều kiện, vòng lặp, lời gọi hàm và closure Lua thật, không phải bảng lệnh để server lắp ráp. Gần cuối file có hai mục dễ sửa bằng source đặt tên biến đầy đủ: **GIAO DIEN CYBER** và **NUT MO MENU**. Source theme/launcher được ghép sẵn ở đó. Muốn đổi màu/bố cục/chữ/hiệu ứng, sửa trực tiếp các mục này trong file menu.lua rồi tải file lên. SOURCE_MAP.json tra vị trí các hàm theo prototype cũ.

Bản khôi phục giữ đủ 1.000 prototype gốc. Có thêm helper Lua và source giao diện; bytecode biên dịch mới có kích thước/sha khác bản bytecode cũ. Không tuyên bố đây là source tác giả ban đầu hoặc đã lấy lại tên biến/comment. Đã so sánh các trường hợp nil varargs/closure/loop/int64/metamethod và kiểm tra 96 hành vi của lõi V1 trong fixture. Chưa kiểm thử trên điện thoại; hiệu năng khác bản native bytecode cũ. Lua không xác định một giá trị duy nhất cho toán tử # trên bảng thưa có lỗ, và bản khôi phục không giữ các gợi ý dung lượng nội bộ của table. Giữ bản cũ để quay lại khi kiểm tra thay đổi tính năng.

## Sử dụng

1. Cài bộ nạp CHANNEL_V15 một lần, giữ file key và ID cài đặt.
2. Sửa menu.lua trên máy của bạn, lưu UTF-8.
3. Web quản trị → **Lua menu** → **Tải Lua lên**. Đặt tên phiên bản, chọn file .lua, nhập ghi chú rồi bấm **Tải lên và biên dịch**.
4. Server lưu nguyên source và biên dịch thành bytecode đúng Lua 5.3/custom của game. Bản lỗi có log và không được chọn. Bản thành công chỉ là đã qua biên dịch, chưa xác nhận mọi tính năng trong game.
5. Bấm **Sử dụng bản này**. Phiên đăng nhập mới sẽ lấy bản đã chọn. Người đang trong game giữ bản đã nhận đến khi đăng nhập lại. Có thể chọn phiên bản cũ để quay lại.
6. **Tải Lua nguồn** lấy lại đúng file đã tải lên; mỗi lần upload là một phiên bản mới, không ghi đè lịch sử.

Menu gửi xuống máy là bundle bytecode, chạy trong RAM, không lưu file menu/cache disk. Bộ nạp pin khóa ký, channel và ABI; release/hash/kích thước lấy từ token đã ký nên đổi menu sau đó không phải phát lại EntranceFlow.lua. Cập nhật chính bộ nạp/login/ABI vẫn có thể cần thay Entry.

File Lua cần trả về factory theo hợp đồng:

```lua
return function(environment)
    return function()
        -- Khởi tạo menu và callback của bạn ở đây.
        environment.ASGA8_20260926 = { ready = true }
    end
end
```

Server chỉ kiểm tra cú pháp/biên dịch và giới hạn kích thước, không thực thi source để kiểm tra tính năng. Hãy kiểm tra bản mới rồi quay về mốc cũ nếu lỗi. Tối đa 8 MB source và 4 MB bundle bytecode. Lưu trữ và quản lý phiên bản chỉ dành cho chủ quản trị đã đăng nhập.

Có thể kiểm tra biên dịch tại máy nếu muốn, với Node.js và project source đầy đủ:

```
node scripts/compile-menu-local.mjs menu/editable/menu.lua artifacts/menu-test.bundle
```

Lệnh này dùng đúng WASM compiler của server, không chạy source và không deploy. Các file menu/core.lua dạng assembly và reading/*.txt vẫn được giữ trong project như bản tham chiếu; file tải lên server ở luồng mới là **menu/editable/menu.lua**.
