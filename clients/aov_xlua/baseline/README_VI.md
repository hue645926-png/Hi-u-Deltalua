# Liên Quân `.5013`: đọc source và dựng lại bản gốc — v7

File thử: **LIEN-QUAN-original-from-readable-v7.5013**.

SHA-256: `daf894fcb40fc38926543d6d3e0f918e14c35da24bfdaadadc414de86092e021`.

Đây là bản dựng lại đúng dữ liệu của file `.5013` bạn gửi: sáu tài nguyên và mọi giá trị payload sau giải mã bằng bản gốc.
Đã build từ source ba lần độc lập và kiểm tra kết quả. Luồng login cũng trở về bản gốc.
Vòng timer của adapter panel NVH ở bản thử trước không nằm trong bản này.

Mật khẩu nhập gói giữ nguyên. Đóng hẳn game trước khi dùng quy trình nhập `.5013` như bản trước, rồi mở lại game.
Game được đo: `com.garena.game.kgvn`, iOS arm64, build **1.64.1.1810130**.
Chưa chạy file mới trên iPhone; chưa khẳng định tương thích với build khác hoặc tình trạng server login cũ.

## Đọc ở đâu

1. [Bắt đầu từ đây](reading/START_HERE_VI.md): sơ đồ, cách đọc và thứ tự nên học.
2. [Thuật toán đã viết lại rõ tên biến](reading/recovered_algorithms.py): giải chuỗi, xử lý key, đổi limb, Montgomery và RSA.
3. `reading/CSharp/`: toàn bộ 95 hàm ở góc nhìn C#, tên call/type đã đối chiếu metadata; có CFG đi kèm.
4. `source/IFix/`: source lệnh có tên hàm, nhãn nhảy, chữ ký call và string riêng; **đây là đầu vào build IFix**.
5. `reading/Lua/`: 26 source giải từ bytecode. Lua dạng text còn lại ở `source/Packages/KernelLua.pkg.bytes/Text/`.
6. `reading/JavaScript/`: 169 source QuickJS đọc được. `reading/QuickJSBytecode/` có toàn bộ disassembly/instruction listing để đối chiếu.
7. `reading/TDR/`: 33 kiểu, 182 trường và header C++ với 215 static_assert.

Tên biến và tên helper tổng hợp giúp đọc, không phải tên gốc đã mất. C# góc nhìn còn chứa slot stack/goto và không phải compilation unit C# hoàn chỉnh.
Build dùng biểu diễn lệnh lossless để giữ tất cả nhánh, handler và inline bits; không lấy giả mã C# chưa xác minh để thay bytecode.
QuickJS được dựng từ biểu diễn đầy đủ bytecode; chưa chứng minh có thể biên dịch 169 file JS mức cao thành bytecode tương đương.
Các file góc nhìn được hash-pin: sửa chúng sẽ báo lỗi, không âm thầm bỏ qua chỉnh sửa.

## Build lại

Cần **Python 3.12**, **Java 21**, dependencies trong `requirements.txt`.
`tools/unluac.jar` 1.2.3.569 được kèm và kiểm tra SHA-256.

```sh
python3 -m pip install -r requirements.txt
python3 -m unittest discover -s tests -p 'test_*.py' -v
python3 -m unittest discover -s tools -p 'test_codec5013.py' -v
python3 build.py --input /path/to/original.5013 --package-out build/LIEN-QUAN.5013
```

PowerShell trên Windows:

```powershell
py -3.12 -m pip install -r requirements.txt
py -3.12 -m unittest discover -s tests -p "test_*.py" -v
py -3.12 build.py --input "C:\path\file-goc.5013" --package-out ".\build\LIEN-QUAN.5013"
```

Lệnh build hỏi mật khẩu qua getpass. File input phải đúng SHA-256 đã pin trong `config/project.json`.
Input dùng để xác thực manifest và đối chiếu; sáu `replacementData` đều lấy từ kết quả compiler, không lấy nguyên blob từ input để giả kết quả build.

Muốn chỉ build sáu tài nguyên, không xuất envelope:

```sh
python3 build.py
```

Muốn lặp đúng ba lần kiểm tra đầy đủ:

```sh
python3 tools/check_three_builds.py --input /path/to/original.5013 --output /path/to/new.5013
```

Encoder sinh key/salt/nonce mới nên hash file `.5013` khác nhau mỗi lần. Điều kiện đối chiếu là **payload và sáu tài nguyên sau giải mã bằng gốc**.
Kết quả từng lần ở `evidence/three-builds.json`; bản bàn giao là lần thứ ba.

## Source nào tạo dữ liệu nào

| Đầu vào | Cách dựng |
|---|---|
| `source/IFix/*/methods/*.ifx` | Assembler có nhãn dựng đủ 95 hàm, branch, handler, inline constant |
| `source/IFix/*/strings/*` | Đọc UTF-8; Lua fragment được xuống dòng có phép chuẩn hóa đảo ngược |
| `source/IFix/*/module.json` | Type/method/field/hook và metadata của module |
| `source/Packages/*/LuaAssembly/*.lasm` | unluac assembler dựng 26 chunk; phục hồi header/signature prefix đúng gốc |
| `source/Packages/*/QuickJSBytecode/*.qbc.hex` | Dựng bytecode đầy đủ, giữ atom/module/function data |
| `source/Packages/*/Text/*` | Source text nguyên văn |
| `source/Packages/*/TDR/*.hex` | Metadata nhị phân TDR, có bản đọc theo kiểu bên `reading/TDR` |
| `source/Packages/*/frames/*.zstd.hex` | Giữ framing nén gốc; luôn giải nén và so với source vừa dựng trước khi dùng |
| `source/Packages/*/package.json` | Thứ tự ZIP, thuộc tính header, kiểu wrapper, digest từng entry |

Build mặc định bắt buộc khớp gốc. `--allow-edits` dành cho thay đổi có chủ đích, vẫn kiểm tra source/gói;
không coi file sửa là tương đương gốc hoặc đã chạy trong game. Header 128 byte của Lua ký được giữ đúng bản cung cấp;
chưa xác minh quy tắc ký khi thay nội dung Lua.

## Kiểm chứng và giới hạn

- 95 hàm assemble → parse → xuất source → assemble khớp; kiểm tra nhãn/handler/inline bits.
- Mô hình thuật toán đọc được đã so với bộ diễn giải bytecode có giới hạn; Montgomery/RSA còn so với số nguyên lớn độc lập.
- Ba lần build sáu tài nguyên đều trùng từng byte file gốc; payload trùng mọi giá trị; envelope mở lại xác thực GCM; gói hỏng bị từ chối.
- Tên/chữ ký được đo từ metadata và UnityFramework đúng build; không tự đặt offset hoặc API.
- Mô hình CFG cũ còn năm chẩn đoán cho finally lồng nhau ở HS4 VM18. Source lệnh giữ nguyên toàn bộ handler/nhánh; không sửa bytecode để làm sạch cảnh báo của mô hình.
- Hai record method HS2 44/49 giống hệt nhau nhưng metadata có hai kiểu trả về của `op_Implicit`. Bản dựng giữ nguyên record; không tự chọn binding khác gốc.
- Lua runtime mà server trả sau login không nằm trong `.5013`; bộ này khôi phục nội dung có trong file, không giả thêm response từ server.

Đối với lỗi lag trước: `evidence/timer-regression/` chứa disassembly và kết quả phân tích.
Mô hình test tái hiện timer nối thêm timer trong cùng frame. Đây là phân tích tĩnh và thử nghiệm mô hình, không phải trace iPhone.

Hoàn tác: đóng game, nhập lại file gốc hoặc bản dựng gốc này, mở lại game để bỏ trạng thái Lua cũ trong RAM.
