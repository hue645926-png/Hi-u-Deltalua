# Server, kết nối và phát hành

**Cập nhật 10/12/2026:** stable hiện V20.5, release
`menu-05f7d97d-3f29-43cf-98a9-527095ccddc9`, giữ V20.4 để rollback.
Scripts upload/activate đã hardcode V20.5 và report `engine-v20-5-*`.
Những ví dụ V16.5 bên dưới là mốc cũ; trước candidate mới phải sửa nhãn và
report nhất quán. Xem `NEXT_AGENT_PROMPT.md` để có trạng thái kiểm thử mới.

## Hạ tầng hiện có

| Thành phần | Giá trị |
|---|---|
| API + web quản trị | https://nvhmod-license-v1.nguyenhieu1842006.workers.dev/ |
| Worker | `nvhmod-license-v1` |
| Cloudflare account | `ac8972a54016586d1e8106cc0658c706` |
| D1 | `nvhmod-license-v1-db` |
| D1 ID | `e97e40d3-0a04-45ff-b69c-0d95b19a1902` |
| Compiler Durable Object | binding `MENU_COMPILER`, class `MenuCompiler` |
| Channel | `stable` |
| ABI | `dfm-lua53-v1` (Lua5.3.6, opcode game và size_t32) |
| Client | CHANNEL_V15 / LOGIN_PROGRESS_V17 |

Các ID trên và RSA public key là cấu hình công khai, không phải thông tin đăng nhập. Cấu hình dùng để build lại Entry ở production/CLIENT_PUBLIC_CONFIG.json. Cấu hình Worker tương đối ở production/wrangler.json.

Không có SSH vào Cloudflare Worker. Sửa bằng source, Wrangler OAuth và API/web quản trị. SSH môi trường Cloud cũ không phải quyền truy cập server production và không cần để tiếp tục dự án.

## Luồng hoạt động

```mermaid
flowchart LR
  Modules[25 module Lua text] --> Build[build.py ghép module và PNG]
  Build --> Admin[Web quản trị tải source]
  Admin --> Compiler[MenuCompiler / Lua53 WASM]
  Compiler --> D1[D1: source và bundle theo phiên bản]
  D1 --> Select[Chọn release cho stable]
  Entry[EntranceFlow.lua / login] --> Auth[Challenge / login / RS256]
  Select --> Auth
  Auth --> Download[Download bundle theo phiên hợp lệ]
  Download --> Verify[Kiểm tra chữ ký / hash / ABI]
  Verify --> Runtime[Adapter và engine trong RAM]
```

src/worker.mjs xử lý cấp phép/admin; src/menu_versions.mjs biên dịch/lưu menu; menu_artifacts chia source/bundle thành chunk trong D1. Server biên dịch nhưng không thực thi Lua upload. Giới hạn source8MiB, bundle4MiB. Bundle gồm adapter và core; transport `NVHR1` + base64url qua HTTPS, **base64 không phải mã hóa**. Client kiểm tra hash/kích thước trong token RS256 trước chạy; private signing key chỉ nằm server.

## Sửa menu — thường dùng nhất

1. Đọc menu/engine_source/README_VI.md; sửa module dưới menu/engine_source/nvhmod/. Giữ tên NVHMOD V1 trong UI, tăng số build nội bộ nếu phát bản mới.
2. Cài dependency rồi build/test ở root repo:

```sh
npm ci
python3 menu/engine_source/build.py
LUA=lua5.3 LUAC=luac5.3 npm test
```

Có thể đặt LUA/LUAC là đường dẫn interpreter/compiler đã cài. Kiểm tra riêng engine nhanh hơn bằng `node --test tests/readable-engine.test.mjs` với hai biến trên. Test có mock API game; vẫn phải thử điện thoại.

3. File upload: **menu/engine_source/dist/NVHMOD_MENU_SOURCE.lua**. Đây là Lua text ghép; build không mã hóa/compile logic. Nếu chỉ sửa file ghép mà không sửa module, lần build sau sẽ ghi đè sửa đó.
4. Vào URL quản trị, đăng nhập bằng mật khẩu trong bản sao lưu riêng. Mục **Lua menu** → chọn file, tên phiên bản mới → **Tải lên và biên dịch**. Chờ `ready`, có thể tải source về đối chiếu. Upload chưa tự thay bản đang chạy.
5. Bấm **Sử dụng bản này**. Channel stable trỏ sang release mới; các phiên bản cũ giữ để rollback. Thoát/mở lại game và đăng nhập lấy bản mới. Phiên đang dùng có thể còn gắn release trước cho đến lần login mới.
6. Nếu lỗi, chọn lại V16.5 hoặc V16.4 trong web; đăng nhập lại. Thu log trạng thái, không lấy key/token.

Menu-only không cần deploy Worker, không ghi lại secret, không tạo lại D1 và không cài Entry mới.

### Công cụ dòng lệnh đang có

- scripts/compile-menu-local.mjs SOURCE.lua OUT.bundle: preflight cùng compiler với server.
- scripts/upload-readable-engine.mjs: build → admin login → upload candidate → kiểm tra source tải về và active cũ giữ nguyên.
- scripts/activate-readable-engine.mjs: chọn candidate → chạy signed production smoke → kiểm tra visible UserWidget fixture → rollback nếu thất bại.
- scripts/smoke-channel-production.mjs: tạo key giả lập riêng, kiểm tra rồi khóa key; không dùng key chủ.

**Hai script upload/activate hiện hardcode V16.5 và đường dẫn report engine-v16-5.** Trước khi phát V16.6, sửa nhất quán version/report paths, xem diff và kiểm tra source hash. Không chạy chúng nguyên trạng rồi tưởng đã tạo phiên bản mới. Chúng đọc .state/production/secrets.json và PUBLIC_CONFIG từ artifacts/channel-v15 hoặc artifacts/login-progress-v17; có thể dựng lại hai config công khai bằng prepare-production-local.mjs.

Không chạy build/test sinh dist đồng thời với upload/compile/hash. Hoàn tất source → build/tests → upload → activate theo thứ tự, tránh đọc dist cũ. Activation yêu cầu source hash đúng candidate.

## API quản trị cho công cụ khác

| Thao tác | HTTP |
|---|---|
| Đăng nhập admin | POST /api/admin/login, JSON password; nhận cookie HttpOnly và csrf |
| Danh sách/bản stable | GET /api/admin/menu-versions |
| Upload | POST /api/admin/menu-versions, JSON version/filename/source/notes |
| Tải lại source | GET /api/admin/menu-versions/ID/source |
| Chọn bản | POST /api/admin/menu-versions/ID/activate, JSON rỗng |
| Đăng xuất | POST /api/admin/logout |

Request thay đổi sau login dùng cookie và X-CSRF-Token; không in cookie/password/token ra log. Thông tin truy cập dự án hiện nằm trong owner-backup/NVHMOD_OWNER_PRIVATE_HANDOFF.zip theo yêu cầu của chủ; giải nén theo RESUME_VI. Cookie phiên và OAuth token vẫn không được lưu trong repo. API user challenge/login/refresh/download và quy tắc device/session nằm src/worker.mjs; dùng SDK hiện có thay vì tự bỏ kiểm tra chữ ký.

## Sửa backend/web

Đọc RESUME_VI trước, sau đó:

```sh
npm ci
node handoff/prepare-production-local.mjs
npx wrangler login --device --browser=false --scopes account:read user:read workers:write workers_scripts:write d1:write
npx wrangler whoami
```

prepare-production-local chỉ tạo config đường dẫn cục bộ, không tạo secrets và không gọi server. Nếu CLI phiên bản mới không hỗ trợ tùy chọn device, dùng quy trình OAuth do `npx wrangler login --help` hướng dẫn. OAuth từ máy cũ không được đưa vào Git/backup.

Sau khi sửa backend/web và kiểm tra liên quan:

```sh
LUA=lua5.3 LUAC=luac5.3 npm test
npx wrangler deploy --dry-run --config .state/production/wrangler.json
```

Khi thực sự cần phát backend, dùng `npx wrangler deploy --config .state/production/wrangler.json`. Lệnh này dùng Worker/D1 đã chỉ định, giữ secret đã cài trên Cloudflare. Chỉ apply migrations có chủ đích nếu schema đổi; không import lại database backup để deploy source.

Nếu sửa lua/adapter.lua, chạy `LUA=lua5.3 LUAC=luac5.3 node scripts/build-lease-adapter.mjs`, kiểm tra artifact src/compiler/adapter-data.mjs, deploy compiler/Worker và biên dịch candidate menu mới. Bundle đã lưu trước đó chứa adapter cũ, không tự được viết lại.

**Không chạy first-time scripts/deploy.mjs vào production cũ với .state trống.** Script đó có thể tạo bộ bí mật mới và ghi lên server, làm key/Entry hiện có mất tương thích. Không đổi KEY_PEPPER, RELEASE_MASTER_KEY hay signing private key trừ khi chủ động làm migration/rotation.

## Build lại Entry khi cần sửa login/bộ nạp

Chỉ khi SDK/login/endpoint/public signing identity thay đổi:

```sh
LUAC=luac5.3 python3 scripts/build-ram-client.py \
  --config handoff/production/CLIENT_PUBLIC_CONFIG.json \
  --out artifacts/login-progress-v17 \
  --single-file --device-info --channel stable
```

Script sẽ đóng gói Entry mới, checksum có thể khác do vật liệu obfuscation ngẫu nhiên. File đang phát nguyên byte được giữ ở client-current/. Không chép source engine vào game. Sao lưu DFM và chỉ thay file cần thiết; không xóa cả DFM. Các hướng dẫn 0/30/31 trong README cũ là legacy.
