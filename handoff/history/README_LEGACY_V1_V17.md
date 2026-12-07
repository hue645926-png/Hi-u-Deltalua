# Lịch sử README V1–V17

Tài liệu lưu lại từ trước lần chuẩn hóa bàn giao ngày 08/12/2026. Các lệnh deploy lần đầu, 0/30/31 và mã hóa local bên dưới thuộc các luồng cũ. Để tiếp tục dự án hiện tại, đọc README.md và START_HERE.md ở root repo; không coi các trạng thái/đường dẫn legacy là hướng dẫn phát hành mới.

---

# NVHMOD V1 — cấp phép online

**Bàn giao mới nhất: đọc [START_HERE.md](../../START_HERE.md)** để biết trạng thái V16.5, source đang dùng, cách tiếp tục bằng máy/AI khác và quy trình server. Các mục legacy bên dưới giữ để tham khảo lịch sử.

Cloudflare Workers + D1, bảng quản trị web tiếng Việt và SDK Lua. Key bắt đầu tính hạn **từ lần đăng nhập thành công đầu tiên**. Không có bot Telegram.

## Bắt đầu với LOGIN_PROGRESS_V17 / CHANNEL_V15

- Source engine có cấu trúc ở **menu/engine_source/nvhmod/**. Đọc **menu/engine_source/README_VI.md**, sửa module rồi chạy `python3 menu/engine_source/build.py`; upload **menu/engine_source/dist/NVHMOD_MENU_SOURCE.lua**. Đây là bản viết lại cấp cao, cần test trên điện thoại.
- Web quản trị → **Lua menu** → chọn file Lua, đặt tên → **Tải lên và biên dịch** → **Sử dụng bản này**. Có log lỗi, tải lại source và chọn bản cũ để quay lại. Tải lên không tự đổi bản đang chạy.
- Điện thoại chỉ cài **BusinessEntrance/EntranceFlow.lua** của CHANNEL_V15 một lần. Giữ các file key/ID/config khác trong DFM. Sau đó thay phiên bản menu trên web áp dụng ở lần đăng nhập mới, không cần phát lại Entry.
- Giao diện đăng nhập mới **LOGIN_PROGRESS_V17** hiển thị tên menu server đã ký và “Đang tải… X%” với thanh tiến trình. Thay riêng Entry lần này để nhận giao diện mới; menu/phiên bản đang chọn trên server giữ nguyên. Tiến trình tăng theo các bước hoàn tất và byte đã xử lý; chỉ báo 100% khi runtime sẵn sàng. Khi API game không báo byte tải dở, tiến trình giữ nguyên trong lúc chờ phản hồi mạng.
- Menu được gửi dưới dạng bytecode vào RAM sau xác thực, không có file menu/cache trên điện thoại. Source chỉ dành cho chủ quản trị.
- Phiên bản đang cấp do mục **Lua menu** trên web quyết định. Source V16.5 sửa màu/font, cuộn cảm ứng, căn theo viewport đầy đủ và chia nhỏ công việc để giảm khựng; giữ bộ ảnh cyber cũ. Các phiên bản trước được giữ để quay lại. `menu/editable/menu.lua` là Lua dịch theo lệnh, giữ làm tham chiếu; source đọc sửa mới ở `menu/engine_source/`.

ZIP source dành riêng cho chủ. **DEPLOYED_PUBLIC_CONFIG.json** là cấu hình công khai để dựng lại bộ nạp đang phát; ZIP không chứa mật khẩu quản trị hay khóa riêng production. Các mục V1–V14 bên dưới được giữ làm lịch sử kỹ thuật; luồng hiện tại là CHANNEL_V15 ở cuối tài liệu.

## Những phần đã có

- Quản trị: tạo key ngẫu nhiên hoặc nhập key có sẵn, số ngày, giới hạn 1–10 định danh cài đặt, gia hạn, khóa/mở khóa, đặt lại thiết bị và nhật ký.
- Key chưa kích hoạt không bị trừ ngày. Đăng nhập sai hoặc vượt giới hạn thiết bị không kích hoạt key.
- Mỗi lần đăng nhập/làm mới dùng challenge một lần và mã mới từ client. Token RS256 được kiểm tra bằng khóa công khai ghim trong Lua, ràng buộc bản phát hành và định danh cài đặt.
- Mỗi định danh cài đặt có một phiên mới nhất. Refresh token được xoay vòng, chỉ lưu băm phía server. Khóa key/đặt lại thiết bị vô hiệu hóa các phiên.
- Lua xác thực lại mỗi 120 giây; mất mạng được chờ thêm tối đa 120 giây, vẫn bị chặn bởi hạn key. Hết phiên thì callback Tick/Timer của lõi dừng và chạy các hàm dọn dẹp hiện có. Game tiếp tục hoạt động.
- V15 tải lõi và adapter từ server sau đăng nhập, đối chiếu hash/kích thước với token đã ký rồi chạy trong RAM. Luồng 31/AES cũ chỉ giữ để tương thích client cũ. Khóa ký riêng không nằm trong client.
- Bản game tham chiếu giữ nguyên từng byte. Khi build EntranceFlow, chỉ thay hai hằng chữ của cửa sổ chào theo `client-base/welcome.json`; lệnh và callback game giữ nguyên. Mốc bytecode lõi cũ vẫn có để quay lại; bản Lua khôi phục được biên dịch lại và có giới hạn được ghi ở menu/editable/README_VI.md.

V15 giữ mã ngẫu nhiên của **bản cài đặt**, đồng thời dùng hash ID thiết bị từ API game khi khả dụng (chi tiết ở DEVICE_V14). Không lấy IMEI/serial và không phải chứng thực phần cứng. Người có key hợp lệ và kiểm soát máy vẫn có thể trích xuất mã trong bộ nhớ.

## Chạy cục bộ

Cần Node 24+, Python 3 và Lua 5.3 (`lua5.3`, `luac5.3`).

```sh
npm ci
npm run setup:local
npm run dev
```

Mở `http://127.0.0.1:8787`. Mật khẩu ngẫu nhiên nằm trong `LOCAL_ACCESS.txt`; không có mật khẩu mặc định. `.state/`, `.dev.vars`, `LOCAL_ACCESS.txt` và file đăng ký release là dữ liệu riêng, không gửi cho người dùng key.

```sh
npm test
npm run test:browser
npx wrangler deploy --dry-run
```

`test:browser` cần Chromium; chỉnh đường dẫn `/usr/bin/chromium` trong test theo máy. `LUA` và `LUAC` có thể chỉ tới compiler/interpreter riêng. Test dùng mock native game; đây không phải bằng chứng chạy thực tế trên điện thoại.

## Đưa lên Cloudflare của bạn

Đăng nhập OAuth, không dán API token/mật khẩu Cloudflare vào source hoặc chat:

```sh
npx wrangler login --device --browser=false --scopes account:read user:read workers:write workers_scripts:write d1:write
npx wrangler whoami
node scripts/deploy.mjs --account ACCOUNT_ID --name TEN_WORKER_RIENG
```

Công cụ tạo D1, áp dụng migration, tạo các bí mật riêng cho production và triển khai Worker cùng web quản trị. Khi chạy lại dùng cấu hình trong `.state/production/`; không tự thay bí mật đang dùng. Không dùng các key/bí mật local cho production.

- URL API được ghi trong `.state/production/PUBLIC_CONFIG.json`.
- Mật khẩu quản trị trong `.state/production/OWNER_ACCESS.txt`.
- Sao lưu riêng `.state/production/` an toàn: mất `KEY_PEPPER` khiến key cũ không đối chiếu được; mất `RELEASE_MASTER_KEY` khiến bản mã cũ không mở được. Nếu mất khóa ký riêng thì cần thay khóa và đóng gói lại client.
- URL preview riêng của ChatGPT không dùng cho HTTP từ game. Cần URL HTTPS công khai `workers.dev` hoặc domain của bạn.

## Đóng gói Lua/test ZIP

Với cấu hình công khai trong ZIP source V15 đã phát:

```sh
python3 scripts/build-ram-client.py --config DEPLOYED_PUBLIC_CONFIG.json --out artifacts/channel-v15 --single-file --device-info --channel stable
python3 scripts/package-manual-login.py --runtime-dir artifacts/channel-v15/TEST --out artifacts/NVHMOD_V15_TEST.zip
```

Đổi menu bằng web **Lua menu**; không cần chạy lại hai lệnh này mỗi lần sửa menu. Chúng dùng Lua 5.3 compiler (`LUAC` hoặc `--luac`). Cài đặt theo HUONG_DAN.txt trong TEST ZIP. Phần còn lại của mục này mô tả đóng gói V1 legacy.

```sh
node scripts/build-client.mjs \
 --endpoint https://TEN_WORKER.TAI_KHOAN.workers.dev \
 --settings .state/production/PUBLIC_CONFIG.json \
 --release-id nvhmod-v1-001 --manual-login
```

ZIP nằm trong `dist/RELEASE_ID/NVHMOD_V1_ONLINE_TEST.zip`. Mỗi lần đóng gói cần ID mới, không tái sử dụng ID. File `.state/releases/RELEASE_ID.json` có khóa giải mã: **chỉ nhập vào web quản trị → Phiên bản**, không đưa file này vào ZIP client. Chạy `node scripts/register-release.mjs --file FILE_PRIVATE --settings .state/production/PUBLIC_CONFIG.json` để nhập bằng công cụ thay vì web.

Sau khi nhập bản phát hành, tạo key rồi chép đủ bốn file `0`, `30`, `31`, `EntranceFlow.lua` từ ZIP vào `DFM/BusinessEntrance` trên điện thoại. Sao lưu trước; **không xóa cả DFM hoặc các file game khác**. Khởi động lại game và nhập key ở cửa sổ NVHMOD. Key cứng cũ không tự được chấp nhận: muốn giữ key đó, phải tạo nó trong web bằng mục “Dùng key có sẵn”.

Nếu lỗi: kiểm tra `DFM/NVHMOD_LICENSE_STATUS.txt` và `DFM/NVHMOD_V1_STATUS.txt`. Các file trạng thái không ghi key/token. Nếu đổi API, khóa ký, bản lõi hoặc ID release thì đóng gói lại cả bốn file.

## Bố cục mã

| Thư mục | Nội dung |
|---|---|
| `src/`, `migrations/` | Backend và D1 |
| `public/` | Web quản trị |
| `lua/` | Crypto, JSON, SDK, màn hình login, adapter và bộ nạp đọc/sửa được |
| `client-base/` | Lõi V1 và byte game đầu vào được giữ nguyên |
| `scripts/` | Chạy local, triển khai, đóng gói, đăng ký release |
| `tests/`, `lua/tests/` | Kiểm tra API, crypto, Lua, native mock và trình duyệt |

Người quản trị cần giữ source và các file PRIVATE. Người dùng chỉ nhận ZIP runtime đã cấu hình đúng API.

## Trạng thái bản triển khai đầu tiên

API/web: https://nvhmod-license-v1.nguyenhieu1842006.workers.dev/

Release: `nvhmod-v1-online-001`. Đã kiểm tra trực tiếp HTTPS → Lua SDK → chữ ký RSA → giải mã lõi V1 đầy đủ, làm mới phiên và thu hồi key trên Workers/D1 production. Chưa thử game trực tiếp trên điện thoại.

Mật khẩu quản trị dùng PBKDF2-SHA256 100.000 vòng để tương thích Workers production, salt riêng, mật khẩu ngẫu nhiên dài và giới hạn tốc độ đăng nhập. Không có mật khẩu chung mặc định.

Khi môi trường mạng yêu cầu proxy, chạy lệnh Node với `NODE_USE_ENV_PROXY=1`. Đây chỉ là cấu hình của công cụ trên máy làm việc, không phải cấu hình cần chép vào game.

Để kiểm tra lại production có chủ đích:

```sh
node scripts/smoke-production.mjs RELEASE_ID
```

Lệnh tạo một key kiểm tra riêng, xác thực và giải mã lõi thực, sau đó khóa key đó. Không dùng key người dùng cho kiểm tra này.

Bản sao lưu chủ sở hữu chứa bí mật backend và khóa bản phát hành; giữ riêng, không đưa vào ZIP runtime. Khi khôi phục trên máy khác, sao chép `production/` vào `.state/production/`, `releases/` vào `.state/releases/` của source rồi chạy `node scripts/rebind-production-paths.mjs` trước khi triển khai lại. Đăng nhập Cloudflare lại bằng OAuth; bản sao lưu không chứa phiên OAuth của tài khoản.

## Sửa cửa sổ đăng nhập trên bản đã phát hành

```sh
python3 scripts/rebuild-login.py --release-dir dist/nvhmod-v1-online-001 --out artifacts/login-fix
```

Bản này chuyển login ra viewport riêng để nhận chạm, đặt chữ làm nội dung của nút để không bị che, tăng kích thước theo màn hình và thêm Dán key / Dán và đăng nhập. Tự điền clipboard chỉ nhận chuỗi có dạng key khi mở cửa sổ trống. API clipboard của từng build game được kiểm tra trước khi gọi; nếu không có, giao diện hướng dẫn dùng Dán trên bàn phím. File trạng thái chỉ ghi tên API và trạng thái hỗ trợ, không ghi nội dung clipboard.

Công cụ giữ nguyên file mã hóa `31`, ID release và cấu hình API; dùng tiếp key đã cấp, không thay backend. Chép đủ 4 file rồi khởi động lại game.

## Bản sửa nhận chạm TOUCH_V2

Màn hình login dùng cùng sự kiện `DFMGameHudDelegates` như menu V1 và luôn kiểm tra thêm `GetInputTouchState` trên `LuaTickController.LateUpdate`. Tọa độ đi qua hình học viewport/root để xử lý DPI, vị trí và tỉ lệ cửa sổ. Nút được kiểm tra bằng sự kiện con trỏ và trạng thái ngón tay, không dựa vào việc gọi trực tiếp `OnClicked`.

Nút **ABC** mở bàn phím trong menu; nhập được key ngay cả khi bàn phím Android hoặc API clipboard chưa được game cung cấp. Chọn **XONG**, rồi **ĐĂNG NHẬP**. Phần trạng thái ghi `ui_build=TOUCH_V2` cùng bộ đếm input; không ghi key hay nội dung clipboard.

## KEY_MODEL_V3 và bản cá nhân

Ô nhập có model riêng để giá trị do Lua đặt không bị một lần `GetText` trả rỗng hoặc callback native chậm xóa mất. Clipboard dạng FText/FString được chuyển thành chuỗi trước khi kiểm tra định dạng. Trạng thái phân biệt không có API, API lỗi, rỗng và nội dung không phải key; không lưu nội dung clipboard.

Tệp `DFM/NVHMOD_LICENSE_KEY.txt` nạp sẵn key. Nếu có thêm `DFM/NVHMOD_AUTO_LOGIN.txt` chứa `1`, client gửi key đúng một lần khi cửa sổ sẵn sàng; không lặp lại tự động sau lỗi. Bản thường không có cờ này nên vẫn chờ thao tác đăng nhập. Key vẫn được kiểm tra bằng API và chữ ký như trước.

```sh
python3 scripts/package-personal.py --runtime-dir artifacts/key-model/TEST --key-json .state/production/phone-key.json --out artifacts/NVHMOD_V1_PERSONAL_LOGIN.zip
```

ZIP cá nhân chứa key người nhận và phải giữ riêng. Source và ZIP runtime thường không có key này. Việc tạo ZIP không gọi đăng nhập và không kích hoạt key.

## HTTP_QUEUE_V4 — vòng đời HTTP native

Callback HTTP chỉ sao chép chuỗi phản hồi và đánh dấu hoàn tất. Giải mã JSON, lưu định danh cài đặt, đổi trạng thái UI và tạo yêu cầu kế tiếp đều chạy trong tick của game. Callback không tự `Unbind`, không gọi `CancelRequest`, không gọi thêm phương thức native `GetResponseCode` chưa được đối chiếu với profile gốc. Mã lỗi ứng dụng được lấy từ JSON API đã có.

Timeout 20 giây là timeout logic: hiển thị lỗi và đóng lượt xác thực đó; giữ tham chiếu native cho đến khi request thật kết thúc. Phản hồi đến muộn bị bỏ qua và tham chiếu chỉ được giải phóng sau một khoảng tick an toàn. Số request native chưa hoàn tất được giới hạn để không giữ vô hạn khi mất mạng.

`NVHMOD_LICENSE_STATUS.txt` ghi `http_stage`, `http_path`, `http_callbacks`, `http_timeouts`, `http_error`, không ghi body request, key, token hoặc phản hồi chứa khóa. Chưa xác nhận nguyên nhân crash trên thiết bị thật; bản sửa loại bỏ thao tác vòng đời/reentrancy không an toàn và thêm dấu mốc để chẩn đoán nếu lỗi native vẫn xảy ra.

## CLIPBOARD_V5

Đã đối chiếu chữ ký SDK để ưu tiên `ULuaExtension.GetFromClipboard()` và `ULuautils.ClipboardPaste("")`; thêm `GPToolGUI.GetClipboardText()` khi build game có API này. Bản trước chỉ thử các lớp phổ biến nên bỏ sót lớp riêng của game. Chi tiết nguồn và chữ ký nằm trong `client-base/CLIPBOARD_API.md`.

Bản ZIP CLIPBOARD_V5 mới tắt cờ tự đăng nhập; vẫn có thể điền sẵn từ key đã lưu hoặc clipboard.

## CLIPBOARD_MANUAL_V6 — thử nút Dán với ô trống

Bản này biên dịch `login_mode=manual` vào module `0`. Mỗi lần mở game, ô key bắt đầu trống; không nạp key đã lưu, không tự đọc clipboard và không tự đăng nhập, kể cả khi file `NVHMOD_AUTO_LOGIN.txt` cũ chứa `1`. Clipboard chỉ được đọc khi người dùng bấm **Dán key** hoặc **Dán và đăng nhập**. Tiêu đề hiển thị `NVHMOD // V1 - DÁN KEY` để nhận biết đúng bản đã nạp.

```sh
python3 scripts/rebuild-login.py --release-dir dist/nvhmod-v1-online-001 --out artifacts/clipboard-manual --manual-login
python3 scripts/package-manual-login.py --runtime-dir artifacts/clipboard-manual/TEST --out artifacts/NVHMOD_V1_MANUAL_PASTE_TEST.zip
```

ZIP vẫn ghi `NVHMOD_AUTO_LOGIN.txt=0`, không chứa key riêng và không xóa key/định danh cài đặt đang có. Buộc dừng game trước khi chép đè đủ bốn file BusinessEntrance. Phần native HTTP queue và lõi mã hóa `31` không thay đổi. Kiểm tra mô phỏng cả Lua text và bytecode xác nhận ô trống trước thao tác, Dán chỉ điền và Dán và đăng nhập chỉ gửi sau khi bấm; chưa kiểm tra clipboard trực tiếp trên điện thoại.

## Bản bảo vệ BUNDLE_V1

`build-client.mjs` hiện đóng cả adapter và lõi vào một gói riêng, rồi mã hóa toàn bộ thành file `31`. Hash SHA-256 trong token RS256 xác nhận cả hai thành phần. Định dạng `NVHB1` bên trong chỉ chia khối bytecode bằng độ dài; tính bí mật và toàn vẹn do lớp AES-256-CTR + HMAC-SHA256 bên ngoài cung cấp. Khóa mã hóa/MAC ngẫu nhiên riêng cho mỗi release; không nhúng vào bốn file runtime.

Sau khi xác thực, client kiểm tra MAC và hash trước, sau đó đọc hai thành phần, biên dịch trong bộ nhớ và khởi động menu. Không lưu bytecode đã giải mã ra DFM. `30` là stub nhỏ, không còn chứa adapter. `0` và `EntranceFlow.lua` chứa mã đăng nhập/crypto cần trước xác thực và được đóng gói thêm như mô tả bên dưới. Game nhúng chỉ thay hai hằng chữ của cửa sổ chào; lệnh của game và lõi gốc được giữ nguyên. Không bổ sung chống debug hay vòng lặp gây treo game.

Phải dùng đủ bốn file cùng bản phát hành. Muốn sửa adapter/lõi, tạo ID release mới và đăng ký trên máy chủ; chỉ `rebuild-login.py` không cập nhật adapter đã nằm trong gói mã hóa. Key không gắn cố định với một release, nên key hiện có tiếp tục dùng nếu còn hiệu lực. Hạn dùng và ràng buộc bản cài đặt giữ theo dữ liệu máy chủ.

```sh
python3 scripts/package-manual-login.py --runtime-dir dist/RELEASE_ID/TEST --out artifacts/NVHMOD_V1_PROTECTED_TEST.zip
python3 scripts/package-source.py artifacts dist/RELEASE_ID
```

Source, file `.state/releases/RELEASE_ID.json` và bản sao lưu riêng chỉ dành cho chủ source. Người dùng key chỉ nhận ZIP runtime. Người kiểm soát thiết bị có key hợp lệ vẫn có thể lấy dữ liệu đã giải mã trong bộ nhớ; bỏ debug và mã hóa không bảo đảm chống crack tuyệt đối.

## STATIC_PACK_V1 — che chuỗi trong bộ khởi động

Trước đây `0` chỉ được biên dịch bỏ debug, nên URL, cấu hình RSA công khai và tên các hàm vẫn đọc được trong bảng hằng chuỗi của bytecode. Build mới đóng gói `0`, `30` và toàn bộ wrapper `EntranceFlow.lua` bằng ChaCha20 với vật liệu mở gói cục bộ ngẫu nhiên cho mỗi file/lần build. Bytecode bên trong được khôi phục nguyên vẹn trong bộ nhớ rồi chạy. Checksum Adler32 phát hiện lỗi dữ liệu trước khi đưa vào compiler; checksum này không phải chữ ký bảo mật.

Đây là **obfuscation để che nội dung khi đọc file tĩnh**. Vật liệu mở gói phải nằm trong client để hiện login trước xác thực, vì vậy không được coi là một bí mật hay thay thế cho lớp AES/HMAC của `31`. Có thể trích xuất phần đã mở trong bộ nhớ. URL và RSA public key vẫn là thông tin công khai khi ứng dụng gọi máy chủ; không có khóa ký riêng hoặc khóa AES/HMAC của release được nhúng thêm. Không thêm kiểm tra debugger, chống dump hay cơ chế gây lỗi game.

`build-native.py` mặc định dùng lớp đóng gói. `--no-static-pack` chỉ dành cho bản debug riêng; `--unpacked-out DIR` xuất bytecode bên trong để chủ source kiểm tra tương thích compiler, phải đặt ngoài runtime và không phân phối. `rebuild-login.py` giữ nguyên `31`, cấu hình API và ID release nên không cần đăng ký lại release. Phải chép đủ bốn file cùng ZIP vì wrapper so khớp chính xác module `0` được nhúng.

Test đối chiếu ChaCha20 với vector RFC 8439 và Node/OpenSSL độc lập; kiểm tra compiler Lua/custom, môi trường, tham số/kết quả, lỗi dữ liệu và việc không lộ các chuỗi cấu hình/hàm trong file phát hành. Test đầy đủ chạy entry đã đóng gói → warmup → `0` đã đóng gói → login manual trống → Dán key → Dán và đăng nhập → Worker ký token → giải mã → mở menu. Source/backup của chủ source vẫn chứa mã và cấu hình đọc được, chỉ ZIP runtime dành cho người dùng key.

## COMPACT_SAFE_V7 — giảm tải và tách các giai đoạn đăng nhập

Khung login còn 960×590, dùng ít hơn chiều rộng/cao viewport, chữ và nút được căn lại. Nền, ô nhập và nút dùng cùng một texture PNG nhỏ với brush nine-slice để bo góc; texture được giữ dùng lại trong phiên. Nếu game không có API texture thì UI dùng nền phẳng. Bàn phím 40 phím chỉ được tạo khi bấm ABC; lúc mở bình thường có năm nút. `client-base/login-corner.png` là tài nguyên tương ứng được nhúng vào Lua. `scripts/preview-login.mjs` tạo ảnh mô phỏng từ cây widget native mock, không phải ảnh chụp trên điện thoại.

Các nút chỉ xếp thao tác vào hàng đợi; đọc clipboard, lưu key, gọi xác thực và cập nhật widget được thực hiện ở lượt UI sau, tránh làm chúng ngay trong callback native OnClicked. Bấm lặp chỉ tạo một thao tác thường trong lượt chờ. Đổi cảnh hủy thao tác gắn với cửa sổ cũ. Callback nạp class đến muộn không làm sống lại cửa sổ đã đóng. Nhãn, trạng thái bật/tắt và biến đổi bố cục chỉ được ghi lại khi thay đổi; bỏ hiệu ứng quét và giảm tần suất ghi file trạng thái.

Tính RSA/AES/HMAC/SHA chạy theo các lát mục tiêu 1,5 ms trên LateUpdate; có lượt Timer dự phòng khi không nhận frame callback. Các điểm nhường xử lý được đặt gần hơn. Quan trọng: luôn đặt lại yield hook sau **mỗi** coroutine.resume, kể cả lúc coroutine còn tạm dừng, để phép hash đồng bộ khác không dùng nhầm hook chỉ hợp lệ trong coroutine. Hoàn tất/lỗi được chuyển sang poll thường, không gọi UI hoặc khởi tạo lõi trong callback frame. AES dùng phép biến đổi bảng chuẩn để giảm số thao tác Lua; kiểm tra khớp Node/NIST và các trường hợp tràn bộ đếm CTR. Thuật toán, định dạng bản mã, khóa và kiểm tra toàn vẹn không đổi.

Khi giải mã xong, UI chuyển sang opening và dọn widget/input trước. Sau khi world ổn định qua hai lượt kiểm tra, biên dịch lõi/adapter; khởi tạo ở lượt kế tiếp. Mỗi bước kiểm tra lại quyền dùng key và phiên kích hoạt để loại bỏ công việc cũ. `31`, release ID và backend giữ nguyên; cần chép đủ bốn file vì `0` và wrapper đã build lại. Chưa thể kết luận nguyên nhân mọi lần văng nếu chưa có log thiết bị.

Các kiểm tra gồm nhấn lặp trong callback, lượt UI đứng yên không ghi lại widget, chuyển cảnh, callback class đến muộn, hook coroutine không rò sang phép tính khác, dữ liệu crypto chuẩn, đường chạm thực và cả luồng entry đóng gói → dán/login → giải mã **lõi V1 đầy đủ** → runtime ready. Nhật ký bổ sung `core_stage`, `crypto_scheduler`, `crypto_slices`, `crypto_max_ms`, `ui_rounded`; không ghi key/token. Số đo benchmark Cloud chỉ dùng so sánh trên Cloud, không phải cam kết tốc độ trên điện thoại.

## ROUND_SAFE_V8 — tương thích bo góc trên các build game

Bản V7 đánh dấu bo góc ngay khi tạo được brush, nhưng bỏ qua kết quả `Border.SetBrush`; nếu native không có hàm này thì nền thực tế vẫn vuông. V8 kiểm tra kết quả gán trên từng widget. Khi cần, gán thuộc tính `Background` rồi gọi `SynchronizeProperties` theo đường tương thích của UI V11. Chỉ dùng đường texture sau khi đã áp dụng được brush; kiểm tra texture rỗng và dùng namespace cache V8 riêng.

Nếu không có API texture hoặc không có cách gán brush, UI vẽ hình bo bằng các dải Border cơ bản ở vị trí cố định. Bốn góc để trống thật trong cây widget, không dựa vào CSS hay ảnh xem trước. Đây là đường dự phòng có cạnh bậc nhỏ; chỉ tạo lúc dựng UI, không tính lại mỗi frame. Nền mặc định của host được làm trong suốt và nền vuông của Button bị tắt; các lớp vẽ vẫn không nhận hit-test nên thao tác dán/đăng nhập giữ nguyên.

`ui_build=ROUND_SAFE_V8`, `ui_round_mode=texture|geometry|mixed|none` và `ui_round_error` ghi rõ đường đang dùng. `ui_rounded` chỉ được đánh dấu khi đã áp dụng brush hoặc tạo hình dự phòng. Tests chạy cả source/bytecode với setter hoạt động, đường Background, thiếu setter và thiếu texture; kiểm tra tọa độ bốn góc không bị tô, phần giữa còn nền và nút vẫn bấm được. Ảnh `preview-login.mjs --geometry` lấy các dải thật từ mock và không thêm bo góc CSS cho chúng. Đây vẫn là mô phỏng; chưa kiểm thử trực tiếp trên điện thoại.

## LOAD_FAST_V9 — timer riêng cho tính toán khi không có LateUpdate

Log thiết bị cho thấy `crypto_scheduler=Timer fallback`, `input_scheduler=Timer` và 900 crypto slices vẫn ở connecting. V8 chỉ resume một slice dự phòng trong vòng poll UI mỗi 100 ms, nên riêng khoảng đợi giữa 900 slices có thể kéo dài khoảng 90 giây. Thay đổi ngân sách CPU đơn thuần không giải quyết được nhịp đợi đó.

V9 giữ UI/HTTP poll ở 100 ms và tách một pulse tính toán 16 ms, ngân sách mục tiêu 3 ms mỗi pulse. Native LateUpdate vẫn dùng ngân sách 1,5 ms; pulse chỉ resume nếu chưa có frame mới kể từ pulse trước. Vì vậy đăng ký native tick thành công nhưng không nhận callback cũng không chặn tính toán. Hết việc thì ngừng pulse; kết quả vẫn xếp vào hàng đợi và được xử lý trên poll thường. Nếu pulse thất lạc, ba poll UI không nhận pulse sẽ tạo lượt mới; ticket loại bỏ callback cũ đến muộn. Thời gian thật vẫn phụ thuộc Timer của game, CPU và tốc độ khung hình; không coi mô phỏng là cam kết giây trên điện thoại.

Thêm tiến độ byte ở ba bước MAC → AES-CTR → SHA-256; phần trăm thể hiện tiến độ công việc qua ba bước, không phải dự đoán thời gian. MAC vẫn phải đúng trước giải mã và hash phải đúng trước khi biên dịch. Không ghi plaintext ra file, không lưu khóa giải mã vào runtime và không bỏ bước xác thực nào. Callback tiến độ trong coroutine chỉ cập nhật Lua state; widget/status vẫn cập nhật ở poll thường. Giữ hạn key khi đổi nhãn tiến độ, bỏ kết quả của lần mở cũ khi phiên kích hoạt đã đổi.

`boot_build=LOAD_FAST_V9`, `crypto_scheduler=Timer pulse|LateUpdate`, `crypto_timer_ticks`, `crypto_native_ticks`, `crypto_pulse_restarts`, `crypto_phase`, `payload_percent` và `payload_elapsed_ms` giúp đối chiếu nhịp trên thiết bị. Khung bo V8, key, release và bản mã `31` giữ nguyên. Chữ key dài được thu nhỏ để tránh đè hướng dẫn. Tests dùng đồng hồ ảo cho 900 slices ở nhánh thiếu/silent LateUpdate và pulse đến muộn; không tăng tần suất UI. Tests crypto xác nhận tiến độ không đổi plaintext và MAC sai không được bước sang giải mã.

## ENTRY_SAFE_V10 — nhập key không đi qua Android IME

Người dùng báo game văng ngay khi chạm ô key trong V9. V9 vẫn có EditableTextBox ẩn nhưng hit-test được, đồng thời gọi SetKeyboardFocus/SetUserFocus. Pcall không bắt được lỗi native/IME làm đóng tiến trình, nên không coi wrapper pcall là biện pháp bảo vệ đủ cho nhánh này. Chưa có stack crash thiết bị để khẳng định mọi nguyên nhân; V10 loại bỏ hẳn đường gọi đó.

Không tạo EditableTextBox/EditableText, không đăng ký OnTextChanged và không gọi focus hay getter/setter nhập văn bản native. Key chỉ nằm trong model Lua, hiển thị bằng TextBlock. Ô key là một Button không nhận keyboard focus; chạm ô hoặc ABC mở bàn phím NVHMOD trong menu, XONG đóng bàn phím. Chạm ô lặp không làm đóng/mở qua lại. Dán key, Dán và đăng nhập, nhập đủ chữ/số/dấu gạch, xóa, ghi nhớ và đổi cảnh vẫn hoạt động. Clipboard trống/lỗi cũng dùng đường bàn phím an toàn này. Các phím chữ dùng mặt Border cơ bản, giảm số widget và thao tác style khi dựng keypad.

`boot_build=ENTRY_SAFE_V10`, `ui_build=ENTRY_SAFE_V10`, `ui_entry_mode=menu_keypad`. Timer tính toán nhanh V9, kiểm tra chữ ký/MAC/hash, khung bo V8, key và `31` không đổi. Tests source/bytecode cố ý cấm constructor editable và mọi API gán focus/IME; kiểm tra chạm ô, chạm lặp, nhập tay hoàn chỉnh, clipboard lỗi, dán/đăng nhập và dọn sự kiện. Tests tọa độ cũng kiểm tra mở keypad bằng raw game pointer/polling. Cần thử trực tiếp trên điện thoại để xác nhận triệu chứng văng đã hết.

## CRYPTO_FAST_V11 — giảm CPU sau xác thực, giữ nguyên bản mã

Đã đo việc nén trên gói 627.106 byte: zlib còn 356.422 byte, LZ4 còn 446.666 byte. Chưa đưa định dạng nén vào runtime: tổng thời gian còn phải tính giải nén và thay đổi bundle. Thay vào đó, V11 tối ưu SHA-256 đang dùng cho MAC và hash của payload, không đổi thuật toán hay định dạng dữ liệu.

Các phép xoay bit được nội tuyến, bảng lịch từ được dùng lại trong từng lời gọi hash, và các bảng trạng thái tạm theo mỗi khối được bỏ. Biến trạng thái vẫn cục bộ theo lời gọi, an toàn khi coroutine tạm dừng. Giá trị trung gian được cộng modulo 2^32 như trước. Kiểm tra NIST, mẫu một triệu byte, dữ liệu ngẫu nhiên quanh biên padding/block và Node/OpenSSL vẫn phải khớp.

Benchmark CPU Cloud trên đúng file 31 đang phát hành, kiểm tra MAC → AES → hash, trước 1,055 s và sau 0,605 s ở lượt đo đầu; plaintext được đối chiếu bằng nhau. Đây không phải thời gian chờ trên điện thoại. Pulse dự phòng 16 ms tăng ngân sách mục tiêu từ 3 lên 4 ms; vẫn nhường xử lý giữa các lát, giữ UI 100 ms, không chạy vòng giải mã đồng bộ chặn UI. Lượt Native LateUpdate giữ ngân sách 1,5 ms.

`boot_build=CRYPTO_FAST_V11`; UI vẫn ENTRY_SAFE_V10 dùng bàn phím nội bộ. HMAC, chữ ký token và hash plaintext vẫn được kiểm tra đầy đủ; `31`, API, ID release, key và lời chào giữ nguyên. Không lưu lõi đã giải mã ra ổ đĩa và không nhúng khóa giải mã cố định để mở trước login. Nếu cần mức gần tức thì trên máy yếu, hướng tiếp theo cần benchmark codec nén hoặc crypto native đã xác nhận tương thích, không chỉ thêm lớp làm rối Lua.

## RAM_MENU_V12 — menu từ server, chỉ chạy trong bộ nhớ

Client public chỉ chứa bộ nạp/login và wrapper giữ nguyên logic vào game. File 31 là marker 59 byte để ghi đè payload mã hóa cũ; không chứa menu hay lõi đã đóng gói. File 30 cũng chỉ là marker. Không có fallback đọc 30/31 khi delivery là ram_v1. Lõi bundle_v1 của protected-002 được giữ nguyên bytecode và SHA-256, chuyển sang module riêng tư `src/runtime_payloads.mjs` trong Worker; module này không nằm trong public assets. Source dành riêng chủ sở hữu vẫn chứa bundle để sao lưu/rebuild; không phát source cho người dùng key.

Sau chữ ký RSA login, client nhận token delivery=ram_v1 và kích thước/hash đã ký, không nhận pk_enc/pk_mac. POST `/api/runtime/menu` mang token và installation ID trong body qua HTTPS, không có credentials trong URL. Worker xác minh chữ ký, scope/thời gian, session đang tồn tại, license active/chưa hết hạn, revision, thiết bị, release enabled và hash trước khi gửi. Các release AES cũ vẫn hoạt động trên cùng API, key và hạn dùng không bị reset.

Dữ liệu bytecode được chuyển thành ASCII Base64url để `GetContentAsString` không làm hỏng byte NUL/UTF-8; đây là mã hóa biểu diễn, không phải mật mã hay biện pháp chống đọc. Body có frame NVHR1. Không dùng JSON parser 32KB cho body menu. HTTP completion chỉ giữ chuỗi trong RAM; game tick mới dispatch, coroutine mới decode/check SHA-256 và load. Xóa tham chiếu chuỗi sau xử lý và không ghi file menu/decrypted cache. Header request/response no-store; response thêm private/CDN no-store/Pragma. Bộ nạp không gọi disk-cache/download-to-file API. Core vẫn có thể ghi lựa chọn/config/status như trước; menu bytecode không được ghi. Khi tiến trình kết thúc, OS thu hồi RAM. Không bảo đảm xóa dấu vết OS forensic hay ngăn dump RAM từ người có key hợp lệ.

Tải lỗi/quá hạn/dữ liệu hỏng đều trở về login, không chạy code và không đọc payload cũ trên disk. Key bị khóa/reset thiết bị/phiên thay thế/release disabled bị chặn ngay ở lần tải tiếp theo. Client dùng lại ENTRY_SAFE_V10, không EditableText hay native focus/IME, giữ nhịp coroutine V11 4ms Timer/1.5ms LateUpdate. Luôn cần mạng cho lần mở menu mới; tốc độ thực tế còn phụ thuộc mạng và khởi tạo core.

Chuẩn bị server và client: `prepare-ram-release.py --payload BUNDLE --config PUBLIC_CONFIG --out dist/RELEASE --release-id RELEASE`, test, deploy Worker rồi đăng ký REGISTRATION.json bằng register-release.mjs. Sau đó `build-ram-client.py --config dist/RELEASE/PUBLIC_CONFIG.json --out artifacts/BUILD`, package-manual-login.py. Chỉ client TEST ZIP được phát cho người dùng key. Không copy src/runtime_payloads.mjs, client-base hoặc source ZIP lên điện thoại.

## SINGLE_FILE_V13 — chỉ phát EntranceFlow.lua

`build-ram-client.py --single-file` thêm config inline_bootstrap=true. Wrapper dùng trực tiếp bootstrap đã nhúng, không đọc hay đối chiếu file 0 ngoài nữa. Tìm thư mục DFM bằng việc mở/đóng EntranceFlow.lua tại các đường dẫn game đã hỗ trợ, không đọc toàn bộ file để dò và không tạo file trung gian. Chỉ dùng chế độ này với ram_v1/bundle_v1; builder từ chối ghép nhánh payload legacy phụ thuộc file 30. Bootstrap vẫn được static-pack bên trong Entry; bảo vệ chuỗi của loader và kiểm tra gói/chữ ký giữ nguyên.

File 30 chỉ là marker ở V12, adapter thực được tải cùng bundle; vì thế không cần ghép marker 30 vào Entry. 31 cũng không cần. Runtime ZIP V13 chứa duy nhất DFM/BusinessEntrance/EntranceFlow.lua và hướng dẫn. Không kèm NVHMOD_AUTO_LOGIN.txt vì manual đã được biên dịch vào bootstrap. Các key, định danh và lựa chọn/config cũ vẫn dùng như trước. Buộc dừng game trước khi thay Entry; có thể xóa riêng 0/30/31 cũ trong BusinessEntrance, giữ các file khác trong DFM.

Không đổi Worker, release nvhmod-v1-ram-003, menu, hash, API hoặc khóa người dùng. `boot_build=SINGLE_FILE_V13`, UI vẫn ENTRY_SAFE_V10. Integration tests dùng bản Entry đã đóng gói, giữ nguyên return game warmup, bỏ toàn bộ 0/30/31 khỏi filesystem giả lập và cấm IO tới chúng, xác thực RSA với Worker fixture, tải đúng lõi V1 rồi chạy trong RAM. Dữ liệu hỏng bị từ chối trước load. Chưa kiểm thử trên điện thoại.

## DEVICE_V14 — thông tin máy và ràng buộc ID từ engine

Trước V14, NVHMOD_INSTALL_ID.txt chỉ chứa 32 byte random do server tạo, không nhận diện phần cứng và có thể bị sao chép. V14 vẫn giữ ID cài đặt để không tự thay khóa/liên kết cũ. Bật bằng `build-ram-client.py --single-file --device-info`; runtime vẫn chỉ có EntranceFlow.lua, cùng menu/release/hash nvhmod-v1-ram-003 trên RAM.

SDK tham khảo DFMLuaSupport_parameters.hpp xác nhận LuaExtension.GetDeviceID, GetDeviceMakeAndModel, GetOSVersion đều không nhận tham số và trả FString; Engine_parameters.hpp xác nhận GameplayStatics.GetPlatformName và KismetSystemLibrary.GetDeviceID tương tự. device_info.lua chỉ gọi nhóm API này, có kiểm tra khả dụng/pcall, không dùng shell, JNI tự đoán hay API serial/IMEI. Chỉ thu thập lúc người dùng bấm login, không gọi mỗi frame. Android/iOS ưu tiên tên platform từ engine, fallback đường dẫn được ghi rõ nguồn. Model/OS không đọc được để trống; serial_status luôn unavailable. Khi ID game hợp lệ có ít nhất 8 ký tự, gửi SHA256('NVHMOD_ENGINE_ID_V1|' + platform + '|' + ID), không gửi ID native nguyên bản. Placeholder/ID rỗng không được giả thành ID máy. Không suy đoán Android ID, IDFV hay số serial từ chuỗi đó.

Migration 0002 thêm native_hash/info_json vào devices, giữ các hàng cũ; trigger chặn hai máy cùng ghi đè binding của cùng installation ID. Key chưa có native hash vẫn tương thích client cũ. Lần login thành công đầu tiên từ V14 có ID game sẽ liên kết thêm native hash. Từ đó cùng ID cài đặt nhưng thiếu/khác native hash bị từ chối tại login, refresh và tải menu. Token đã ký có dhw, client so với fingerprint lúc login, server so với hàng devices ở lần tải. Không tự tiêu hao slot mới, reset thiết bị hay đặt lại hạn dùng khi chỉ nâng cấp cùng ID cài đặt. Nếu xóa file cài đặt thì vẫn cần chức năng Đặt lại thiết bị như trước. Khi đã bind ID game, rollback client cũ không gửi fingerprint sẽ bị từ chối; chủ key có thể reset thiết bị để chuyển hoặc liên kết lại. Client/API không có native ID giữ chế độ installation_only và UI ghi rõ yếu hơn.

Web Chi tiết key → Thiết bị đã liên kết hiển thị Android/iOS, model, OS, SHA-256 ID cài đặt, SHA-256 ID game, nguồn ID, build client, release menu, package, lần đầu/gần nhất, serial không khả dụng. “Vừa xác thực” chỉ là session hợp lệ có heartbeat trong 240 giây gần nhất. Model/OS là metadata client gửi, không phải chứng thực phần cứng; DOM escape toàn bộ chuỗi và giới hạn kích thước JSON. Không lưu hoặc trả raw ID native, số seri, IMEI; bỏ trường thừa do client gửi. Metadata mới chỉ xuất hiện sau khi thiết bị đăng nhập bằng V14. Admin và CSRF vẫn bắt buộc cho các route xem/sửa key.

Đây là binding bằng dữ liệu do ứng dụng báo, không phải chống giả mạo tuyệt đối: client bị sửa có thể báo lại cùng fingerprint. Muốn chứng thực máy thật cần native bridge cùng Android Play Integrity hoặc iOS App Attest với challenge phía server; pure Lua trong game không tạo được bảo đảm đó. Chưa có đo/kiểm thử trên điện thoại. Tests dùng SDK mock Android/iOS, source/bytecode collector, signed login + single Entry + full V1, race binding, copy-ID refusal trên login/refresh/download, upgrade/rollback, giữ dữ liệu qua migration, browser desktop/mobile/XSS. Production smoke tạo một key riêng với ID giả lập rồi khóa lại, không đăng nhập hoặc sửa key thật của chủ.

## FULL_SOURCE — bổ sung toàn bộ lõi menu dạng text

Thư mục menu/ bổ sung toàn bộ core đang dùng, bản Lua theo lệnh có thể dựng lại đúng bytecode, bản giải biên dịch cấp cao để đọc, source thật của cyber UI/launcher và mọi asset. Xem menu/README_VI.md. Không coi bản reading có goto lỗi là đầu vào build. build-menu-source.py --verify đối chiếu core và bundle với gói server hiện tại; --apply-ui biên dịch source GUI/nút mở menu mà không đổi tính năng ngoài hiển thị. Không tự triển khai server hoặc thay client. Đây là source khôi phục có gắn nguồn gốc, không tuyên bố lấy lại tên biến/comment tác giả đã mất.

## CHANNEL_V15 — tải Lua nguồn lên, server biên dịch và quản lý phiên bản

Source engine cấp cao mới là **menu/engine_source/**; chạy build.py để tạo **dist/NVHMOD_MENU_SOURCE.lua** rồi upload. Bản menu/editable/menu.lua là bản dịch theo lệnh trước đó và được giữ làm tham chiếu. Source V16 là bản viết lại; xem README_VI.md trong engine_source về module, kiểm tra và tương thích trên điện thoại.

Web có mục Lua menu: upload .lua + tên/ghi chú, server compile, lưu source/bundle bất biến theo UUID, log lỗi, tải source và chọn bản sử dụng/quay lại. Source và artifact tách thành chunk D1 (48 KB raw mỗi chunk), metadata/hash/trạng thái ở menu_versions, bản đang dùng ở menu_channels. Migration 0003 giữ nguyên license/key/device/hạn dùng cũ. Mỗi upload là version mới, không tự activate; failed không thể activate. Job compiling bị ngắt quá 5 phút được đánh dấu lỗi. Key/admin/CSRF kiểm tra như trước; source chỉ tải bởi admin. Bản cũ trước upload giữ làm mốc rollback.

Compiler thật: Lua 5.3.6 C → WebAssembly compile-only, chuyển ABI/opcode custom bằng codec. Chạy trong MenuCompiler Durable Object; main Worker chỉ xác thực/forward upload. Lua source không được thực thi trên server. Wasm input/allocator/output limits, error traps, filesystem/network stubs được nêu trong compiler/README.md. Request body lớn không đi qua JSON parser 32 KB của client. Base64url là lớp truyền bytecode qua API FString, không là mã hóa.

V15 giữ một file Entry, manual key, keypad an toàn, nhận diện thiết bị V14 và RAM-only. Nó pin public signing key/issuer/audience/channel/ABI, kiểm tra nonce/device/time/signature; token ký chứa rid/hash/size/version đã chọn. Login mới dùng stable.active_release_id. Refresh có token phiên để giữ rid cũ; đang chơi không hot-swap core. Chọn phiên bản khác hoặc rollback áp dụng lần login mới, không cần rebuild/phát Entry mỗi lần đổi menu. Client cũ V14 vẫn pin bản cũ và tiếp tục dùng trước khi cập nhật V15. Phiên bản upload không thể tải qua challenge legacy để bỏ qua chọn channel.

Deploy cần binding MENU_COMPILER, export MenuCompiler, SQLite DO migration tag v1-menu-compiler và D1 migration0003. Cấu hình mẫu và deploy.mjs đã có. Không đưa secret/admin password vào source/client. Luồng kiểm tra gồm native vs WASM compiler, full source → signed channel → packed Entry → full runtime, upload lỗi không đổi active, source roundtrip, phiên cũ pin rid, chọn mới/rollback, browser/mobile/XSS và Worker/D1/DO thật.
