# Dán cho công cụ tiếp theo

Tôi là chủ NVHMOD. Tiếp tục dự án trong repo này, giao tiếp tiếng Việt. Đọc START_HERE.md, AGENTS.md, handoff/CONTEXT_VI.md, SERVER_AND_RELEASE_VI.md và RESUME_VI.md trước.

Mốc bàn giao mới nhất: 10/12/2026 giờ Việt Nam. Production `stable` đang phát **V20.5**, release `menu-05f7d97d-3f29-43cf-98a9-527095ccddc9`; giữ V20.4 `menu-6a3d7b38-a0d4-44a9-88f2-acd0e4a1b4b0` để rollback. Client vẫn CHANNEL_V15/LOGIN_PROGRESS_V17. Source phát triển là **26 module** ở `menu/engine_source/nvhmod/`, không phải opcode ở `menu/editable/`. Source là bản viết lại, không phải source gốc V11 được khôi phục đầy đủ.

Các thay đổi đã phát:

- V20.4: bù giật dọc trong AIM có bật/tắt và mức 0–1,5 độ; mức dự đoán 0–200%; sửa tất cả thanh số để kéo/chạm được bằng delegate và polling. Chủ dự án đã phản hồi phần giảm giật OK; chưa có xác nhận thiết bị cho chọn vùng mới.
- V20.5: Vị trí ngắm chỉ còn **Đầu / Cổ / Chân / Hở là dính**. Cổ/chân lấy xương thật. Tự chọn vùng dùng trace từng điểm, không dùng LineOfSightTo toàn actor thay thế; kết quả không rõ không được coi là vùng hở. Có ngân sách truy vấn, quét xoay vòng và xác nhận lại vùng đang giữ. Cấu hình Ngực/Bụng cũ chuyển về Đầu. Dự đoán dùng điểm vùng đã chọn.
- Giữ dựng sẵn toàn bộ 7 tab/ảnh/font/nút trước ready; mở menu/chuyển tab/skin pager không tạo widget mới. Giữ cơ chế backup/restore retry.

Xem `handoff/reports/engine-v20-5-*.json`, `handoff/logs/test-aim-v20-5-project.log`, `handoff/previews/aim-v20-5-regions-preview.png`. Preview là ảnh fixture, không phải ảnh điện thoại. Tên "Hở là dính" không phải bằng chứng mọi viên đạn đều trúng. Chưa xác nhận native trace/collision channel, bone mapping và GetBulletSpeed trên thiết bị thật.

Kiểm tra gần nhất bằng Node 24.22.1, Python3, Lua 5.3.6: regions 153 assertion, runtime source/WASM 286 assertion, recoil 25, prediction 27, slider 38; UI/interaction/adapter PASS. Toàn project **61/64 test PASS**; ba test encrypted bootstrap `bundle_v1` lỗi `corrupted precompiled chunk`, đã tái hiện trên snapshot Git trước thay đổi V20.4 (log `handoff/logs/test-aim-v20-4-baseline.log`). Không mô tả thành toàn bộ test đều pass. Signed production smoke đã qua và key thử đã khóa; không dùng key điện thoại thật.

Tiếp tục theo yêu cầu mới của chủ; không tự reset hoặc đổi bản active chỉ để bắt đầu công việc. Sửa module → build → test → upload/compile → activate. Menu-only không deploy Worker hay cài Entry. Script upload/activate hiện hardcode V20.5; đổi đồng bộ version/report cho candidate mới và hoàn tất build/tests trước upload.

Trên Cloud/Linux: cài Node24+, Python3, Lua5.3; `npm ci`, `PYTHONUTF8=1 python3 menu/engine_source/build.py`, `LUA=lua5.3 LUAC=luac5.3 npm test`. Đường dẫn tool Windows trong log chỉ là môi trường máy cũ. Git checkout có thể đổi CRLF/LF: manifest hash theo source chuẩn hóa LF, report production hash theo byte đã upload trên Windows. Khi phát bản mới phải đối chiếu hash của chính artifact mới, không dùng report cũ cho file vừa build.

`handoff/FILE_MANIFEST.json` và `handoff/production/menu-versions-snapshot.json` là snapshot V16.5 ngày 07–08/12; không dùng chúng để kết luận release hiện tại. Ưu tiên START_HERE, phần cập nhật đầu CONTEXT_VI và reports V20.5.

Bí mật dự án và D1 đã được tôi cho phép lưu trong owner-backup/NVHMOD_OWNER_PRIVATE_HANDOFF.zip ở repo Private này; khôi phục vào .state/ theo RESUME_VI khi cần. Không hỏi tôi dán private key/token lên chat và không in chúng ra log. Không chạy deploy.mjs first-time vào production cũ với state trống, không đổi signing identity/pepper/D1. Dùng handoff/prepare-production-local.mjs để rebase config, đăng nhập OAuth Cloudflare lại khi cần deploy backend.
