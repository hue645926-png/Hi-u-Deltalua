# V16 — dựng Menu34 từ timer sảnh

Sau xác thực và mount, timer gọi phần UI đã liên kết vào HS4. Cờ lobbyPaint tránh vẽ hai lần khi getter bắt đầu chạy. Vùng chạm nút đóng đã khớp khung ở tỷ lệ mặc định. Xem verification.json và auth/tests/test_menu_touch_audit.py. Chưa thử v16 trên iPad.

# Liên Quân .5013 v15 — sửa đường gọi dựng menu

Target: `com.garena.game.kgvn`, iOS arm64, build `1.64.1.1810130`, Unity `2022.3.5f1`.
ABI `aov-xlua-5013-v1`; backend NVHMOD `/api/aov/v1/auth/*` riêng với DFM.

V15 sửa lệnh gọi UI không thể tới trong module Menu34: đặt lời gọi tại đường
return chung, truyền đúng instance, tách counter UI khỏi config và dựng lần đầu
không phụ thuộc chạm màn hình. V14 nạp module nhưng chưa gọi được UI; người dùng
đã báo `NVH-MENU-UI-TIMEOUT: __nvhMenuCanvas` trên iPad. V13 chỉ xác thực.
Luồng hiện tại: xác thực → VM18 → hai module IFix → đủ widget/font mới đóng key.
Nếu nạp lỗi hoặc quá 15 giây chưa đủ widget, trả lỗi và gỡ runtime, khôi phục
hai patch gốc. Không dùng thông báo thành công để kết luận menu đã mở.

## Nguồn và độ đầy đủ

| Vị trí | Nội dung và nguồn |
|---|---|
| `inputs/original.5013` | File người dùng gửi, SHA256 `38acf5517d64f077b90f221c348bbb4c28d6ed0412f032ae10db865d2833d67e` |
| `baseline/source/` | IFix có nhãn, Lua và QuickJS bytecode của sáu tài nguyên gốc; dựng lại trùng từng byte |
| `baseline/reading/` | C# để đọc và bảng lệnh QuickJS; không phải source C#/JS cấp cao gốc có thể biên dịch |
| `recovery/original_runtime.py` | Giao thức gốc dựng thành Python dễ đọc: RSA/HMAC, KRX1/AES, chia vùng và thứ tự nạp |
| `runtime_payload/source/` | IFix có nhãn để sửa/build, nhập từ `LQFullMenu34.bytes` trong repo Bola của chủ |
| `runtime_payload/reference/Menu34Full.cs` | C# menu của chủ để đọc/đối chiếu; không phải đầu vào compiler của project này |
| `auth/` | Lua/Python cho NVHMOD, HTTP native, nạp/gỡ menu và kiểm tra GUI |
| `source/` | Snapshot tài nguyên sau khi sinh client; không sửa trực tiếp phần sinh tự động của HS4 |

**Chưa lấy lại được payload menu mà server cũ trả.** V15 dùng bộ nạp gốc và
runtime LQFull/Menu34 của chủ; chưa chứng minh giống menu remote gốc 100%.
Menu34 có hai tab còn placeholder, nền phẳng thay bộ sprite gốc. QuickJS giữ
bytecode và bảng lệnh đủ để dựng lại; chưa có toàn bộ JS cấp cao tương đương.

Kiểm toán gốc xác thực GCM, dựng đúng cả sáu tài nguyên, 95 method IFix,
26 Lua source và 169 module QuickJS/2.878 function. Không có trailer IFix
chưa phân loại. Xem `recovery/evidence/original-coverage.json`.
Runtime nhập có 74 method/47 hook; 1.030 extern và toàn bộ hook/field đã
phân giải với metadata build đích. Bỏ hook `IsAtMyTeam` để tránh đưa lại lỗi
banner, đổi font built-in sang `LegacyRuntime.ttf` theo Unity 2022.

## Build và sửa source

Python 3.12, Java 21, make/C compiler; dependency pin trong `requirements.txt`.
Lua 5.3.6 và unluac 1.2.3.569 đi kèm. Chạy từ thư mục này:

```sh
python3 -m pip install -r requirements.txt
make -C vendor/lua-5.3.6/src generic
python3 auth/build_login_patch.py
python3 -m unittest discover -s auth/tests -p 'test_*.py' -q
python3 -m unittest discover -s recovery/tests -p 'test_*.py' -q
python3 -m unittest discover -s baseline/tests -p 'test_*.py' -q
python3 -m unittest discover -s baseline/tools -p 'test_codec5013.py' -q
python3 build.py --output /path/to/AOV-v16.5013
```

Build hỏi mật khẩu gói; giữ mật khẩu gốc `bannei.ai.vn`. Chỉ dữ liệu và digest
`HeroSkin_4.bytes` thay đổi; năm tài nguyên còn lại giữ đúng gốc. GUI constructor
VM36 giữ nguyên. Đầu ra được giải mã/xác thực và đối chiếu lại ngay sau build.

Sửa login/vòng đời trong `auth/*.lua` hoặc generator Python. Sửa menu/logic trong
`runtime_payload/source/*/methods/*.ifx` và `strings/`, rồi chạy:

```sh
python3 runtime_payload/accept_source_edits.py
python3 auth/build_login_patch.py
```

Tool kiểm tra CFG/stack và cấm thay native binding chưa đối chiếu lại. Mỗi thay
core tạo release/hash mới, cần đăng ký trên backend trước khi thử thiết bị.
Xem `runtime_payload/README_VI.md` để nhập và đối chiếu lại module từ binary.

Tích hợp cục bộ với repo server, dùng Worker/D1 thật và license test riêng:

```sh
python3 auth/local_integration.py --server-root /path/to/Hi-u-Deltalua
```

Đăng ký release và smoke server hiện có, không deploy Worker:

```sh
python3 auth/smoke_aov.py --owner-backup /path/to/private-backup.zip --lua vendor/lua-5.3.6/src/lua
```

Client source không chứa mật khẩu admin, key thật, private signing key hoặc
OAuth token. Key smoke được khóa và admin logout sau kiểm tra. Không đổi DFM.

## Kiểm chứng và thử iPad

Kết quả cụ thể ở `verification.json`, `deployment.json` và report `auth/`.
80 unit test và tích hợp Worker/D1 đã qua. Getter và thân hàm UI IFix được
interpreter chạy thật, không tự tạo sẵn các widget bắt buộc trong testdriver.
API C#/Unity và việc game gọi frame hook vẫn mô phỏng. **V15 chưa thử trên iPad**;
không coi các kiểm tra này là xác nhận ESP/AIM/skin hay UI thật hoạt động.

Đóng hẳn game trước khi nhập candidate đúng build và giữ bản gốc để quay lại.
Vào sảnh → nhập key NVHMOD → đợi đủ menu → mở/đóng menu, đổi cảnh, đăng xuất.
Nếu lỗi, ghi nguyên mã `NVH-MENU-*`/`NVH-AOV-*` và thời điểm; không gửi key/token.
`NVH-MENU-UI-EXCEPTION` cho biết thân UI đã catch exception. Số `[ui=…]` cuối
timeout là số lần thân UI đã vào; `ui=0` chưa chứng minh hook được game gọi.
Không xóa toàn bộ dữ liệu game. Trở lại gói gốc và khởi động lại game là cách
rollback bên ngoài khi native runtime bị lỗi.
