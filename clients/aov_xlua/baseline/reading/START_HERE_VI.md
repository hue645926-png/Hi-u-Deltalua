# Cách đọc bộ source

`5013` là định dạng chứa dự án và các tài nguyên thay thế, không phải đuôi của một ngôn ngữ lập trình.
Khi nhập gói, ứng dụng lấy sáu tài nguyên đã dựng để ghi vào các đường dẫn khai báo trong project.

```mermaid
flowchart LR
  A[Source có nhãn và bảng dữ liệu] --> B[Assembler IFix / Lua / package]
  B --> C[6 tài nguyên]
  C --> D[Payload plist + digest]
  D --> E[Envelope .5013 có xác thực GCM]
```

## Nên đọc theo thứ tự

Đầu tiên mở `recovered_algorithms.py`. Các hàm ngắn xử lý chuỗi và key cho thấy cách chương trình nhận input.
Sau đó đọc `CSharp/HeroSkin_4/M00007_LicenseExchange.reading.cs`, rồi VM8/16/19/18 để đi theo đường đi của request/response.
Đoạn Lua GUI dài đã tách vào `../source/IFix/HeroSkin_4/strings/S00122.lua.fragment` và `S00130.lua.fragment`.

Khi thấy một call, đối chiếu file `.ifx` cùng số M ở `source/IFix/HeroSkin_4/methods/`.
`.ifx` ghi tên opcode và chữ ký native, đủ mọi lệnh để assembler dựng lại; C# là góc nhìn diễn giải để dễ theo luồng.
`functions.json` liệt kê đủ 95 hàm và đường dẫn, không cần tìm trong đống số offset.

## Đọc luồng login gốc

| Hàm HS4 | Vai trò đã đối chiếu |
|---|---|
| M1 | Hook vào lúc vào sảnh, gọi startup |
| M2 | Thử credential lưu/nguồn key rồi mở GUI khi cần |
| M3, M4 | Hex + XOR khóa lặp để giải chuỗi |
| M5, M6, M23, M28 | Đọc, tạo khóa băm, lưu và xóa credential |
| M7 | Tạo nonce, tạo request, gửi HTTPS và chuyển response cho M18 |
| M8 | Tạo key trao đổi ngẫu nhiên và các field form |
| M9 | Byte → chuỗi hex thường |
| M10–M14 | RSA 2048, biểu diễn limb và phép nhân Montgomery |
| M15 | HMAC-SHA256 |
| M16, M17 | Gửi request và percent-encode ký tự ngoài ASCII trong URL |
| M18–M20 | Kiểm tra/giải response, xử lý các segment, chạy Lua/nạp module, xóa buffer |
| M21, M22, M25–M27 | Metadata license, chuỗi JSON và cài đặt PlayerPrefs |
| M29–M32 | Tìm đường dẫn file key, đọc clipboard và nhận diện hình dạng key |
| M33–M36 | Thông báo, escape Lua, mô tả lỗi và ghép GUI |
| M38–M45 | Nhận diện/chặn lệnh key trong các kênh chat và hiển thị kết quả |

Nhận dạng hình dạng key (M32) không cấp quyền: nó chỉ giúp quyết định một đoạn chat có vẻ là key.
Đăng nhập hợp lệ vẫn phải đi qua luồng xác thực gốc. Bản dựng này không đổi server hoặc bỏ bước login.

## Ý nghĩa của ký hiệu

- `M00007`: chỉ số hàm trong IFix module; không phải địa chỉ native.
- `E0016`: hàm ngoài; chữ ký đầy đủ ở comment và `resolved-signatures.json`.
- `T0014` / `F0014`: chỉ số type / field; `A0000` là slot anonymous storey.
- `S00122`: chuỗi trong file tương ứng. Không để chuỗi lớn che kín mã hàm.
- `L00035`: nhãn tại slot lệnh, mỗi slot 8 byte. Assembler tính lại branch offset.
- `a0`, `v0`: tên tổng hợp của argument/local vì tên local gốc đã mất.
- `__edge`, `__stack`: giữ giá trị khi hai nhánh nhập lại. Xóa chúng có thể làm mất logic.
- `I4`, `U4`, `I8`, `U8`: cast số nguyên 32/64 bit có dấu/không dấu.
- `Leave` của VM lưu đích rồi đi vào finally; không tương đương nhảy bỏ finally.

Ví dụ source thật trong một hàm:

```text
L00015:
    Brfalse        L00035
...
    Call           M00018 argc=4
```

Nó biểu diễn nhánh điều kiện và lời gọi hàm, có thể dựng lại thành đúng bytecode.
Các `bits=0x...` giữ nguyên cả bit của float/NaN để không thay giá trị do in/làm tròn số.

## Các thuật toán đã viết lại để học

`decode_literal` giải hex, XOR khóa 32 byte lặp rồi đọc UTF-8. Chuỗi rỗng hoặc độ dài lẻ trả rỗng.
`hex_nibble` giữ nhánh fallback đúng file gốc; không tự thêm kiểm tra ký tự chưa có trong bytecode.
`escape_lua_string` escape dấu nháy/backslash/LF và bỏ CR trước khi ghép script Lua.
`parse_key_command` phân biệt `/key`, `/status`, key dạng nhận diện và chat thường.

RSA ở đây dùng 256 byte, số mũ 65537. M11/M14 đổi giữa big-endian byte và 64 limb uint32.
M13 tính `(a*b*R^-1) mod n` với `R=2^2048`, dùng carry và giảm modulo từng limb.
Các hằng trong file đã được kiểm tra: `n[0]*230750563 ≡ -1 (mod 2^32)` và hằng thứ hai bằng `R² mod n`.
M10 thêm padding rồi dùng 16 phép bình phương Montgomery, một phép nhân base và đổi ra khỏi miền Montgomery.
Test đối chiếu cả bytecode lẫn `pow(message, 65537, modulus)`, không chỉ so source với chính nó.

## Khi sửa source

Sửa source có nhãn hoặc bảng string nếu muốn đổi IFix. Build mặc định sẽ phát hiện thay đổi so bản gốc.
Chỉ dùng `--allow-edits` khi có chủ đích tạo bản khác gốc và chuẩn bị kiểm thử trên đúng build.
Sửa file C# góc nhìn hay JS giải ra chưa được compiler mức cao hỗ trợ sẽ báo lỗi; project không bỏ qua thay đổi của bạn.
Đọc `../README_VI.md` để biết phần nào đã compile, phần nào mới là góc nhìn và giới hạn runtime.
