# Dán cho công cụ tiếp theo

Tôi là chủ NVHMOD. Tiếp tục dự án trong repo này, giao tiếp tiếng Việt. Đọc START_HERE.md, AGENTS.md, handoff/CONTEXT_VI.md, SERVER_AND_RELEASE_VI.md và RESUME_VI.md trước.

Server hiện cấp NVHMOD V1 build V16.5, channel stable, client CHANNEL_V15/LOGIN_PROGRESS_V17. Source để phát triển là 25 module cấp cao ở menu/engine_source/nvhmod/, không phải bản opcode ở menu/editable. Repo có dump Lua để tra API, backend Cloudflare Workers/D1, web admin, compiler WASM, SDK login và Entry đang phát.

Yêu cầu gần nhất đã làm: rà source theo dump; chuẩn bị đầy đủ 7 tab/ảnh/font/nút trước ready; mở/chuyển tab/skin pager không tạo widget mới; sửa API alias và backup/restore retry. 61/61 test và signed production fixture đã qua, CHƯA có test trực tiếp điện thoại cho V16.5. Không khẳng định mọi ESP/skin/native đã đúng chỉ từ fixture. Tiếp tục theo lỗi/nhu cầu mới tôi cung cấp; đừng tự reset hoặc thay bản đang chạy.

Sửa module → build.py → test → upload Lua text qua web admin → chờ compile ready → chọn dùng. Menu-only không deploy Worker hay cài Entry. Nếu dùng script upload/activate cần đổi nhãn/report V16.5 hardcode cho build mới. Giữ rollback và không dùng key chủ để test.

Bí mật dự án và D1 đã được tôi cho phép lưu trong owner-backup/NVHMOD_OWNER_PRIVATE_HANDOFF.zip ở repo Private này; khôi phục vào .state/ theo RESUME_VI khi cần. Không hỏi tôi dán private key/token lên chat và không in chúng ra log. Không chạy deploy.mjs first-time vào production cũ với state trống, không đổi signing identity/pepper/D1. Dùng handoff/prepare-production-local.mjs để rebase config, đăng nhập OAuth Cloudflare lại khi cần deploy backend.
