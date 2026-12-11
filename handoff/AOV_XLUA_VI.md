# Nhánh Liên Quân XLua riêng

**AOV v15 hiện tại:** v14 đã được người dùng thử và báo timeout thiếu canvas.
Đã sửa call UI không thể tới/thiếu instance và counter dùng chung trong IFix.
80 test cùng tích hợp Worker/D1 cục bộ đạt; thân UI được interpreter chạy với
Unity API mô hình hóa. V15 chưa thử iPad. Đọc `handoff/AOV_V15_MENU_CALL_VI.md`
(từ root repo); nội dung v14 bên dưới là lịch sử.

**Hiện tại v14:** đã nối runtime từ source Bola của chủ vào bộ nạp gốc, có
candidate `.5013`, source và 77 unit test đạt. Release mới đã đăng ký và qua
smoke AOV thật; không deploy Worker. Chưa thử iPad, chưa lấy lại remote menu
gốc. Đọc [AOV_V14_RUNTIME_VI.md](AOV_V14_RUNTIME_VI.md). Các mục v13 dưới là lịch sử.

Module server: `src/aov_xlua.mjs`. Client được lưu tại `clients/aov_xlua/`.

**V13 chưa có luồng nạp menu tính năng.** Người dùng đã báo login thành công
nhưng bấm OK không có menu. Xem [AOV_MENU_MISSING_VI.md](AOV_MENU_MISSING_VI.md).
Các kết quả production bên dưới chỉ xác nhận xác thực/vòng đời phiên.

Đã deploy ngày 11/12/2026, Worker version
`c1ba4206-e4b8-48f1-91f5-dd41dd8b2333`. Release v13
`aov-5013-auth-v7-2b00350c18df` đã đăng ký; smoke production AOV đạt login,
RS256, đổi key, refresh và revoke. DFM cũng qua regression HTTPS/signature,
bundle hash, device binding, refresh và revoke; stable giữ V20.10 cùng hash
source trước deploy. Hai key test đều đã khóa và admin đã logout.
Xem `reports/aov-xlua-v13-deployment.json`; rollback Worker cũ
`231fe0b8-8b8e-4e8f-b034-466b20f5a8d3`. Chưa test Unity/iPad.

| Phần | Liên Quân | Delta Force hiện có |
|---|---|---|
| Runtime | XLua + IFix, iOS arm64 build 1.64.1.1810130 | UE/Slua |
| API login | `/api/aov/v1/auth/{install,challenge,login,refresh}` | `/api/auth/*` |
| ABI | `aov-xlua-5013-v1` | `dfm-lua53-v1` |
| HTTP | GET + header base64url JSON cho WebRequest gốc | POST JSON |
| ID cài đặt | `AOV1_` + 43 ký tự | ID cũ giữ nguyên |
| Runtime menu | Tài nguyên `.5013` của LQ | Channel/menu compiler hiện có |

Kho key, giới hạn thiết bị, thời hạn, chữ ký RS256, nonce và thu hồi dùng chung core policy. AOV từ chối channel/release DFM, nhận Unity device source riêng và kiểm tra claim `game`/`client_abi`. Không import schema/backup, không đổi secret, signing key hoặc stable channel.

Server không thực thi XLua của game. Adapter engine chạy trong client; module server cung cấp giao thức và kiểm tra đúng runtime. Không nạp bytecode/menu của DFM vào LQ.

## Client

Transport mới không đọc `_G` qua `LuaEnv.DoString`, không trả function/object array từ Lua và không gọi `LuaFunction.Call`. Input là chuỗi qua handler chat đã chặn trước đường gửi game; request/async/stream nằm trong một virtual static slot IFix. Output là chuỗi Lua được escape bằng helper gốc. Key/token không ghi vào PlayerPrefs; PlayerPrefs chỉ giữ mã trace/loại exception.

Native GET dùng WebRequest/Headers/BeginGetResponse gốc, polling IAsyncResult và đọc stream bất đồng bộ. Header `X-Resource-Manifest-Context` chứa base64url của JSON, không đưa key lên URL. Base64 chỉ là encoding; kết nối vẫn phải HTTPS. Bản client kiểm thử HTTP loopback có cờ `test_only` và không được xuất thành gói production.

## Kiểm tra

```sh
npm ci
node --test tests/aov-xlua.test.mjs tests/api.test.mjs tests/device-api.test.mjs
LUA=/path/to/lua53 LUAC=/path/to/luac53 npm test
python3 clients/aov_xlua/auth/local_integration.py --server-root "$PWD"
```

Toàn dự án server: 69/69 pass. Client: 23 auth/native/GUI + 18 baseline + 14 codec pass. Tích hợp Worker/D1 cục bộ qua HTTP thật đi hết login, RS256, đổi key, refresh và thu hồi; output IFix chạy bằng Lua thật. Native C#/IFix vẫn được mô hình hóa/diễn giải, chưa chạy trên iPad.

## Triển khai đúng Worker hiện có

```sh
node handoff/prepare-production-local.mjs
npx wrangler login --device --browser=false --scopes account:read user:read workers:write workers_scripts:write
npx wrangler whoami
npx wrangler deploy --dry-run --config .state/production/wrangler.json
npx wrangler deploy --config .state/production/wrangler.json
```

Không chạy `scripts/deploy.mjs` first-time; không tạo lại secret/D1. Kiểm tra tài khoản có account ID trong config trước deploy. Dry-run đã build thành công module mới; deployment chỉ được coi xong khi config API và smoke production mới qua.

Sau deploy:

```sh
python3 clients/aov_xlua/auth/smoke_aov.py \
  --owner-backup owner-backup/NVHMOD_OWNER_PRIVATE_HANDOFF.zip \
  --lua /path/to/lua53
```

Smoke kiểm tra `/api/aov/v1/config` trước mọi thay đổi admin, đăng ký release client tương ứng, dùng key test riêng, khóa key và logout. Không dùng key trong ảnh/điện thoại của chủ. Gói client v13 chỉ nên thử trên thiết bị sau khi module đã deploy và release được đăng ký; trước đó endpoint mới trả 404.

Trạng thái triển khai xem báo cáo đi kèm; source/commit và dry-run không chứng minh đã deploy hoặc chạy game.

Preflight công khai: urllib mặc định nhận Cloudflare `403 / 1010`; request
tự nhận diện `NVHMOD-AOV-XLua/1.0` nhận JSON `404 NOT_FOUND` cho API AOV
chưa deploy. Smoke dùng User-Agent ứng dụng này. Metadata build đích không
có `HttpWebRequest.set_UserAgent`, nên client không thêm extern đó; quyền
đi qua edge của WebRequest native vẫn chưa xác minh trên thiết bị. Xem
`reports/aov-public-api-predeploy.json`. Không coi lỗi edge này là bằng chứng
nguyên nhân của `XLua.LuaException` trước đây.
