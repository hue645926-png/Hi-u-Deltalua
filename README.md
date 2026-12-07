# NVHMOD V1 — bàn giao để tiếp tục phát triển

Repo Private: **https://github.com/hue645926-png/Hi-u-Deltalua**, nhánh **main**. Cập nhật bàn giao: **08/12/2026, giờ Việt Nam**. AI/công cụ tiếp theo có thể tiếp tục từ repo này mà không cần đọc lại chat.

## AI tiếp theo đọc theo thứ tự

1. [START_HERE.md](START_HERE.md) và [AGENTS.md](AGENTS.md): điểm bắt đầu và quy tắc làm việc.
2. [CONTEXT_VI.md](handoff/CONTEXT_VI.md): yêu cầu của chủ, đã sửa gì, lỗi cũ và việc tiếp theo.
3. [SERVER_AND_RELEASE_VI.md](handoff/SERVER_AND_RELEASE_VI.md): kết nối server, build/upload/chọn phiên bản, deploy backend.
4. [RESUME_VI.md](handoff/RESUME_VI.md): khôi phục trên máy mới và thông tin truy cập.
5. [README engine](menu/engine_source/README_VI.md), [rà source V16.5](menu/engine_source/SOURCE_AUDIT_V16_5.md), [bảng API](menu/engine_source/API_AUDIT_V16_5.json).

Chủ có thể đưa [NEXT_AGENT_PROMPT.md](handoff/NEXT_AGENT_PROMPT.md) cho AI khác để tiếp tục.

## Trạng thái tại mốc bàn giao

| Thành phần | Đang dùng |
|---|---|
| Menu server đã chọn | **NVHMOD V1 - V16.5 READY MENU + API AUDIT** |
| Channel / release | `stable` / `menu-62261968-41d4-4662-bb85-88386872c3f3` |
| API và web quản trị | https://nvhmod-license-v1.nguyenhieu1842006.workers.dev/ |
| Backend | Cloudflare Worker `nvhmod-license-v1`, D1 `nvhmod-license-v1-db` |
| Client đang phát | `CHANNEL_V15` / login `LOGIN_PROGRESS_V17`, một file EntranceFlow.lua |
| Source engine | 25 module Lua cấp cao, 9 PNG, branding **NVHMOD V1 / V1.0** |
| Kiểm tra | **61/61 test** và luồng HTTPS/chữ ký/tải menu bằng native fixture đã qua; bản chuyển máy cũng qua 61/61 |

V16.5 chuẩn bị đủ **7 tab, font, ảnh và nút trước runtime.ready**. Mở/đóng, lần đầu chuyển tab, đổi mục và phân trang skin dùng lại widget. Có sửa API alias/context/out-array, giữ dữ liệu gốc khi khôi phục native lỗi và tránh khôi phục nhầm object game tái dùng.

**Chưa thử trực tiếp V16.5 trên điện thoại.** Những lỗi chủ từng báo về ESP lệch/lag, vật phẩm, FPS/camera, vũ khí và skin cần đối chiếu lại trong game; fixture không chứng minh mọi tính năng đã đúng. Source hiện tại là bản viết lại đọc được, không phải source V11 gốc phục hồi nguyên vẹn. Dump Lua thiếu định nghĩa C++, chưa thể tuyên bố đã phục hồi đầy đủ mọi API native.

## Source và dữ liệu nằm ở đâu

| Vị trí | Vai trò |
|---|---|
| `menu/engine_source/nvhmod/` | **Nơi sửa engine hiện tại**: UI, ESP, AIM, vật phẩm, vũ khí, nhân vật, skin, camera, context/runtime |
| `menu/engine_source/dist/NVHMOD_MENU_SOURCE.lua` | Lua text ghép để upload server |
| `lua/` | SDK login, input/clipboard, HTTP queue, crypto/JSON, adapter và bộ nạp |
| `src/`, `migrations/`, `public/` | Backend, schema D1 và web quản trị |
| `src/compiler/`, `compiler/` | Lua5.3/WASM và ABI bytecode game |
| `client-current/` | Entry đang phát, giữ nguyên byte |
| `references/game-lua-dump/` | 3.582 file dump để tra API; không thực thi cả bộ |
| `references/user-inputs/` | Archive V11, skin-only và các đầu vào còn lưu |
| `client-base/`, `menu/reading/`, `menu/editable/` | Mốc/tham chiếu cũ, không phải source engine chính để sửa |
| `handoff/production/`, `handoff/reports/`, `handoff/logs/` | Cấu hình, snapshot phiên bản và bằng chứng kiểm tra/phát hành |
| `owner-backup/` | Backup truy cập dự án và D1 đã được chủ yêu cầu lưu trong repo Private |

## Sửa menu và phát bản mới

Cần Node24+, Python3 và Lua5.3 (`lua5.3`, `luac5.3`, hoặc đặt LUA/LUAC theo executable có sẵn).

```sh
git clone https://github.com/hue645926-png/Hi-u-Deltalua.git
cd Hi-u-Deltalua
npm ci
```

Sửa module trong **menu/engine_source/nvhmod/**, rồi chạy từ root:

```sh
python3 menu/engine_source/build.py
LUA=lua5.3 LUAC=luac5.3 npm test
```

Đăng nhập web quản trị → **Lua menu** → upload **menu/engine_source/dist/NVHMOD_MENU_SOURCE.lua** và đặt tên build mới → **Tải lên và biên dịch** → chờ `ready` → kiểm tra candidate → **Sử dụng bản này**. Upload chưa tự đổi bản đang chạy. Server biên dịch bytecode, lưu nhiều phiên bản và chọn bản cấp cho channel stable.

Mở lại game và đăng nhập để nhận bản đã chọn. Giữ bản cũ để rollback; nếu lỗi, chọn lại phiên bản trước trên web. **Menu-only không cần deploy Worker, tạo lại D1 hoặc thay Entry.** Client xác thực key rồi tải bundle adapter+menu qua HTTPS, kiểm tra chữ ký/hash và chạy trong RAM, không lưu menu/cache xuống DFM.

Khởi tạo UI một lần vẫn cần thời gian; yêu cầu là không dựng nút dần sau khi người dùng mở/chuyển tab. Không chép source engine vào game và không xóa toàn bộ DFM.

Hai script upload-readable-engine.mjs/activate-readable-engine.mjs hiện hardcode nhãn và report V16.5: đổi nhất quán trước build mới. Hoàn tất build/test rồi mới upload/activate, không chạy song song các bước sinh dist. Xem tài liệu server cho CLI, smoke và rollback.

## Backup truy cập và sửa backend

Theo yêu cầu của chủ, **[owner-backup/NVHMOD_OWNER_PRIVATE_HANDOFF.zip](owner-backup/NVHMOD_OWNER_PRIVATE_HANDOFF.zip)** đã có trong repo Private. Archive không có mật khẩu bổ sung, chứa mật khẩu quản trị, private signing key/pepper/master key, key chủ, vật liệu release legacy và snapshot D1. Xem [hướng dẫn backup](owner-backup/README.md).

Khôi phục từ root clone:

```sh
unzip owner-backup/NVHMOD_OWNER_PRIVATE_HANDOFF.zip -d .
node handoff/prepare-production-local.mjs
```

Sau đó dùng web để quản lý menu. Nếu sửa backend/web, đăng nhập lại Cloudflare OAuth và làm theo SERVER_AND_RELEASE_VI.md. OAuth Cloudflare/GitHub không nằm trong backup. Config helper chỉ sửa đường dẫn cục bộ, không tạo secret hay thay server.

Giữ Worker/D1 và signing identity/key hiện có. **Không chạy first-time scripts/deploy.mjs vào production cũ với .state trống**, vì có thể tạo rồi ghi đè bộ bí mật. Không import SQL backup vào D1 đang hoạt động khi chỉ cần sửa source. Không cần in giá trị secret ra chat/log để thao tác.

## Việc cần tiếp tục

Không còn thay đổi engine local chưa upload ở mốc V16.5. Bắt đầu từ yêu cầu hoặc phản hồi test mới của chủ:

- Xác nhận build, mở menu/lần đầu từng tab và kéo nội dung/thanh cuộn.
- Đối chiếu ESP box/xương/FOV, vật phẩm, FPS/camera, vũ khí và từng loại skin trên máy thật.
- Dùng window_average_ms/window_max_ms và profile_* tìm chi phí; max_frame_ms là đỉnh từ khởi động. Không giảm nhịp toàn runtime để che việc dựng menu.
- Thu NVHMOD_ENGINE_STATUS.txt, NVHMOD_V1_STATUS.txt và các dòng trạng thái liên quan trong NVHMOD_LICENSE_STATUS.txt; log không cần key/token.

Ghi chú cũ có thể nói pending hoặc phiên bản thấp hơn; ưu tiên CONTEXT_VI.md và audit V16.5. [README lịch sử V1–V17](handoff/history/README_LEGACY_V1_V17.md) được giữ để tra cứu. Hướng dẫn 0/30/31 và mã hóa menu local ở đó thuộc luồng legacy.
