# NVHMOD — đọc trước khi tiếp tục

**AOV v15 hiện tại:** v14 đã được người dùng thử và báo timeout thiếu canvas.
Đã sửa call UI không thể tới/thiếu instance và counter dùng chung trong IFix.
80 test cùng tích hợp Worker/D1 cục bộ đạt; thân UI được interpreter chạy với
Unity API mô hình hóa. V15 chưa thử iPad. Đọc `handoff/AOV_V15_MENU_CALL_VI.md`
(từ root repo); nội dung v14 bên dưới là lịch sử.

**AOV v14 hiện tại (11/12/2026):** đã dựng candidate `.5013` với VM18 gốc và
runtime LQFull/Menu34 của chủ; 77 test và smoke production AOV đạt. Chưa thử
iPad, chưa thu được menu remote gốc; hai tab còn placeholder. Đọc
[handoff/AOV_V14_RUNTIME_VI.md](handoff/AOV_V14_RUNTIME_VI.md).
Các đoạn v13 ngay bên dưới là lịch sử chẩn đoán trước khi dựng v14.

**Bổ sung AOV XLua, 11/12/2026:** nhánh `aov-xlua-login-v1` có module login
Liên Quân riêng ở `src/aov_xlua.mjs` và client v13 ở `clients/aov_xlua/`.
Đọc [handoff/AOV_XLUA_VI.md](handoff/AOV_XLUA_VI.md) trước khi tiếp tục.
**Lỗi đã xác nhận v13:** xác thực thành công nhưng chưa nạp menu AOV.
Đọc [AOV_MENU_MISSING_VI.md](handoff/AOV_MENU_MISSING_VI.md); đang thiếu
payload Lua/IFix mà server gốc trả sau đăng nhập. Auth smoke không phải menu test.
Module đã deploy production, version `c1ba4206-e4b8-48f1-91f5-dd41dd8b2333`;
release v13 đã đăng ký và qua smoke AOV/DFM trên server thật. Chưa test iPad.
DFM stable đã đối chiếu vẫn V20.10, không đổi source/hash/release khi deploy.
Các mục V20.5 bên dưới là snapshot source DFM cũ trong nhánh này.

Repo này là bản bàn giao để chủ dự án tiếp tục bằng công cụ/AI khác. Mốc cập nhật mới nhất: **10/12/2026 (V20.5), giờ Việt Nam**. Không cần đọc lại toàn bộ cuộc trò chuyện.

**GitHub riêng tư:** https://github.com/hue645926-png/Hi-u-Deltalua — nhánh `main`. Snapshot source đầu tiên: `989829541b9fae6feed5953478c78b1e07c8045d`. Xem handoff/GITHUB_BACKUP_VI.md để tiếp tục trên máy khác.

**Đang chạy live trên production:**
- **Menu channel `stable`**: `NVHMOD V1 - V20.5 AIM HEAD NECK LEGS EXPOSED REGIONS` — release ID `menu-05f7d97d-3f29-43cf-98a9-527095ccddc9`. Vị trí ngắm chỉ còn **Đầu / Cổ / Chân / Hở là dính**, kiểm tra vật cản từng điểm cho chế độ tự chọn vùng. Giữ bù giật dọc, dự đoán 0–200%, thanh kéo và bố cục hai cột V20.4. Giữ V20.4 `menu-6a3d7b38-a0d4-44a9-88f2-acd0e4a1b4b0` để rollback. Source/WASM và signed production fixture đã kiểm tra; **chưa test chọn vùng trên điện thoại**. Không deploy Worker hoặc thay Entry.
- **Cloudflare Worker (`nvhmod-license-v1`)**: Version ID `231fe0b8-8b8e-4e8f-b034-466b20f5a8d3` — gồm Admin Panel (`/`), Seller Portal tách biệt (`/seller` — quản lý đại lý, tạo key prefix riêng, upload logo 2 bước xác nhận, tải `EntranceFlow.lua` white-label ChaCha20), và giao diện Login Cosmic Purple (`lua/login_ui.lua` + `src/compiler/entrance-base-data.mjs`).

**Server/web quản trị:** https://nvhmod-license-v1.nguyenhieu1842006.workers.dev/ (Admin: `/`, Seller: `/seller`)

## Đọc theo thứ tự

1. [Ngữ cảnh, yêu cầu, đã sửa và việc tiếp theo](handoff/CONTEXT_VI.md).
2. [Cấu trúc, server, kết nối và quy trình upload](handoff/SERVER_AND_RELEASE_VI.md).
3. [Chuyển sang máy/công cụ khác và dữ liệu riêng](handoff/RESUME_VI.md).
4. [Hướng dẫn sửa engine](menu/engine_source/README_VI.md), [rà source V16.5](menu/engine_source/SOURCE_AUDIT_V16_5.md), [bảng API](menu/engine_source/API_AUDIT_V16_5.json).
5. [Lời nhắn có thể đưa cho AI tiếp theo](handoff/NEXT_AGENT_PROMPT.md).

## Những gì đã lưu

| Vị trí | Nội dung |
|---|---|
| `menu/engine_source/` | Source engine Lua cấp cao, 26 module, 14 PNG Cosmic Purple, tests và file Lua ghép hiện tại (`V20.3`) |
| `lua/` | SDK login Cosmic Purple (`login_ui.lua`), clipboard/input, HTTP queue, JSON/crypto, private adapter branding |
| `src/`, `migrations/`, `public/` | Backend Cloudflare Worker, schema D1, web Admin (`/`) và Seller Portal (`/seller`, `src/sellers.mjs`) |
| `compiler/`, `src/compiler/` | Compiler Lua 5.3/WASM và chuyển bytecode theo ABI game |
| `client-current/` | Entry V17/CHANNEL_V15 đang phát, một file EntranceFlow.lua |
| `client-base/`, `menu/reading/`, `menu/editable/` | Mốc nhị phân/tham chiếu cũ; không phải engine mới để phát triển |
| `references/game-lua-dump/` | 3.582 file dump Lua người dùng gửi, chỉ tra cứu, không thực thi |
| `references/user-inputs/` | Các đầu vào người dùng còn có trong workspace, gồm V11/skin/dump |
| `handoff/production/` | Cấu hình công khai, định danh Worker/D1, ảnh chụp danh sách phiên bản đã xác nhận |
| `handoff/reports/`, `handoff/logs/` | Báo cáo phát hành và kết quả kiểm tra đã chạy |
| `handoff/history/` | Ghi chú tiến độ cũ; tài liệu CONTEXT_VI là trạng thái mới nhất |
| `handoff/previews/` | Ảnh UI từ fixture; không phải ảnh test điện thoại |

Theo yêu cầu bổ sung của chủ dự án, repo Private hiện có cả **[owner-backup/NVHMOD_OWNER_PRIVATE_HANDOFF.zip](owner-backup/NVHMOD_OWNER_PRIVATE_HANDOFF.zip)**: mật khẩu quản trị, key chủ, khóa ký/pepper, vật liệu release và snapshot D1. Xem handoff/RESUME_VI.md để khôi phục. OAuth token Cloudflare/GitHub không nằm trong archive; đăng nhập lại khi cần. Đọc source, sửa engine và chạy kiểm tra local không cần giải nén backup.

**61/61 test đã qua ở mốc V16.5; chưa test trực tiếp trên điện thoại.** Không coi fixture là chứng nhận mọi native API/ESP/skin hoạt động đúng trong game.

README.md ở root đã được chuẩn hóa cho trạng thái hiện tại. README lịch sử V1–V17 nằm tại handoff/history/README_LEGACY_V1_V17.md để tra cứu; không làm theo luồng cũ có 4 file hoặc mã hóa menu local khi chỉ sửa menu hiện tại.
