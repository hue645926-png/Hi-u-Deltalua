# NVHMOD — đọc trước khi tiếp tục

Repo này là bản bàn giao để chủ dự án tiếp tục bằng công cụ/AI khác. Mốc bàn giao: **08/12/2026, giờ Việt Nam**. Không cần đọc lại toàn bộ cuộc trò chuyện.

**GitHub riêng tư:** https://github.com/hue645926-png/Hi-u-Deltalua — nhánh `main`. Snapshot source đầu tiên: `989829541b9fae6feed5953478c78b1e07c8045d`. Xem handoff/GITHUB_BACKUP_VI.md để tiếp tục trên máy khác.

**Đang chạy:** `NVHMOD V1 - V16.5 READY MENU + API AUDIT`, channel `stable`, release `menu-62261968-41d4-4662-bb85-88386872c3f3`.

**Server/web quản trị:** https://nvhmod-license-v1.nguyenhieu1842006.workers.dev/

## Đọc theo thứ tự

1. [Ngữ cảnh, yêu cầu, đã sửa và việc tiếp theo](handoff/CONTEXT_VI.md).
2. [Cấu trúc, server, kết nối và quy trình upload](handoff/SERVER_AND_RELEASE_VI.md).
3. [Chuyển sang máy/công cụ khác và dữ liệu riêng](handoff/RESUME_VI.md).
4. [Hướng dẫn sửa engine](menu/engine_source/README_VI.md), [rà source V16.5](menu/engine_source/SOURCE_AUDIT_V16_5.md), [bảng API](menu/engine_source/API_AUDIT_V16_5.json).
5. [Lời nhắn có thể đưa cho AI tiếp theo](handoff/NEXT_AGENT_PROMPT.md).

## Những gì đã lưu

| Vị trí | Nội dung |
|---|---|
| `menu/engine_source/` | Source engine Lua cấp cao, 25 module, 9 PNG, tests và file Lua ghép hiện tại |
| `lua/` | SDK login, clipboard/input, HTTP queue, JSON/crypto, adapter |
| `src/`, `migrations/`, `public/` | Backend Cloudflare, schema D1, web quản trị |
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
