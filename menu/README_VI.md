# Source lõi menu NVHMOD V1

**Source engine cấp cao V16:** đọc **engine_source/README_VI.md**; sửa các module nvhmod/ rồi chạy build.py để ghép file upload. Bản editable/menu.lua trước đó là dịch theo lệnh, còn tài liệu V14 phía dưới giữ mốc bytecode cũ để đối chiếu/quay lại.

Gói này bổ sung phần menu còn thiếu trong ZIP source V14. Nó cùng lõi đang được server gửi xuống, không lấy một bản V11 cũ khác để thay vào.

## Đọc và sửa ở đâu

- `ui/cyber_ui.lua`: source Lua viết trực tiếp cho bố cục, màu, cỡ chữ, hiệu ứng và các thẻ giao diện.
- `ui/cyber_launcher.lua`: source Lua viết trực tiếp cho nút mở menu, nhãn NGƯỜI/BOT, màu và kích thước.
- `reading/menu.decompiled.lua.txt`: bản giải biên dịch cấp cao đầy đủ 61.654 dòng để đọc/tìm các chức năng. Tên dạng L0_1 do công cụ đặt vì tên biến gốc đã bị xóa. Bản này có nhánh goto lỗi do công cụ giải biên dịch, nên không đưa trực tiếp vào build. Các PNG dùng cho bản đọc ở reading/assets/embedded.
- `core.lua`: toàn bộ lõi ở dạng **Lua theo lệnh (assembly)**, 1.000 prototype/hàm, 58.691 lệnh, 13.509 hằng số. Có tên opcode, tham số register, chú thích PC và hằng chuỗi; không phải blob bytecode/hex/base64 giấu trong một file .lua. Tất cả lệnh và dữ liệu của lõi đều có ở đây, có thể chỉnh và dựng lại. PNG được tách ra assets, không phải mã.
- `PROTOTYPES.json`: tra đường dẫn prototype, dòng trong core.lua và các hằng chuỗi gợi ý chức năng. R[n] là thanh ghi, K[n] là hằng, U[n] là biến được closure giữ; các chỉ số bắt đầu từ 0.
- `MANIFEST.json`: nguồn gốc, hash, số hàm/lệnh và hash từng asset.

Đây là source khôi phục, không phải source tác giả ban đầu với đầy đủ tên biến/comment. Phần đọc cấp cao và phần assembly được ghi rõ để không nhầm bản đọc với đầu vào có thể build. Không thay tên file reading thành .lua rồi coi là đã khôi phục đúng ngữ nghĩa.

## Dựng lại để kiểm tra

Cần Python 3, Lua 5.3 và luac 5.3. Mọi đường dẫn dưới đây chạy từ thư mục NVHMOD_V1_ONLINE trong ZIP.

```sh
LUA=/duong/dan/lua LUAC=/duong/dan/luac python3 scripts/build-menu-source.py --out artifacts/menu/core.custom.luac --bundle-out artifacts/menu/menu.bundle --verify
```

Khi chưa sửa, core phải có SHA-256 `e4c7aa8e940933020d1c0316d77795c79e4d62bbbe5478dc96c703cb7389c354`; bundle phải có SHA-256 `2d4e5a785012c110cc314310f0a57dd2b3e6235850db3aeec8b530c12c7d69cc`, trùng gói server hiện tại. Công cụ chỉ đọc dữ liệu source/biên dịch, không chạy các tính năng game.

Để biên dịch lại cả hai file giao diện cấp cao, thêm `--apply-ui`. Khi source chưa sửa, tùy chọn này cũng dựng lại đúng từng byte lõi hiện tại. Nó giữ factory giao diện gốc trong wrapper và ghép đúng các upvalue có sẵn của hai hàm nút mở menu. Các tính năng khác không bị thay.

Sau khi sửa source, bỏ `--verify` vì tùy chọn đó yêu cầu giống bản hiện tại. Chỉnh nhãn/nút/màu/bố cục trong ui/*.lua rồi dùng --apply-ui. Chỉnh hằng/lệnh chức năng trong core.lua thì build trực tiếp; không dùng --apply-ui nếu muốn giữ các chỉnh sửa assembly ở chính những hàm giao diện mà --apply-ui sẽ ghi đè.

Ví dụ:

```sh
LUA=/duong/dan/lua LUAC=/duong/dan/luac python3 scripts/build-menu-source.py --out artifacts/edited/core.custom.luac --bundle-out artifacts/edited/menu.bundle --apply-ui
```

Các opcode là lệnh Lua 5.3 custom của game; A/B/C, Bx/sBx/Ax đã ghi theo dạng tương ứng. I64/F64 giữ đúng 8 byte của số, kèm giá trị số ở comment để không mất bit float/âm 0. Không thay đổi chỉ số K, thứ tự hàm con hoặc upvalue khi chưa đối chiếu chỗ sử dụng.

## Cập nhật server

Source ZIP là bản làm việc cục bộ. Build không tự deploy, đăng ký release hay sửa key/server. Bundle mới cần đóng gói/đăng ký/triển khai theo luồng RAM trong README chính. Bộ nạp V14 đang cố định release/hash; khi đổi lõi cần tạo bộ nạp tương ứng. Công cụ prepare-ram-release hiện giữ một RAM payload trong Worker, nên không triển khai thay release đang dùng nếu chưa có kế hoạch chuyển client hoặc giữ cả payload cũ.

Đây là gói riêng của chủ sở hữu, không phát cho người dùng key hoặc copy toàn bộ vào điện thoại. Client cài trên máy vẫn là EntranceFlow.lua; source menu ở gói này dùng để đọc/sửa/build.
