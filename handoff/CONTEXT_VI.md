# Ngữ cảnh và tiến độ hiện tại

**AOV v15 hiện tại:** v14 đã được người dùng thử và báo timeout thiếu canvas.
Đã sửa call UI không thể tới/thiếu instance và counter dùng chung trong IFix.
80 test cùng tích hợp Worker/D1 cục bộ đạt; thân UI được interpreter chạy với
Unity API mô hình hóa. V15 chưa thử iPad. Đọc `handoff/AOV_V15_MENU_CALL_VI.md`
(từ root repo); nội dung v14 bên dưới là lịch sử.

## AOV v14 hiện tại — 11/12/2026

Đã dựng candidate bằng bộ nạp gốc và runtime LQFull/Menu34 của chủ. Xác thực
NVHMOD → nạp/gỡ IFix → kiểm tra widget/font đã có source và test; 77 unit test
và smoke AOV production đạt. Chưa thử iPad và chưa khôi phục remote menu gốc.
Đọc [AOV_V14_RUNTIME_VI.md](AOV_V14_RUNTIME_VI.md); các mục v13 dưới là lịch sử.

## AOV XLua riêng — 11/12/2026, nhánh aov-xlua-login-v1

**Báo lỗi sau test v13:** người dùng thấy kích hoạt thành công nhưng không
có menu sau OK. Source xác nhận chưa nối callback/bộ nạp menu sau auth;
Worker AOV chỉ có auth API. Chưa tìm được payload menu Lua/IFix server gốc
trong đầu vào đã rà. Xem `AOV_MENU_MISSING_VI.md`; chưa phát candidate sửa menu.

Theo yêu cầu chủ: Liên Quân dùng adapter XLua/IFix riêng; không chạy client
Slua/UE của Delta Force. `src/aov_xlua.mjs` cung cấp API `/api/aov/v1/`,
ABI `aov-xlua-5013-v1`, ID `AOV1_…`, Unity device profile và claim game/ABI
có chữ ký. Dùng chung core key/expiry/device/session/revoke của Worker.
Client và source `.5013` nằm ở `clients/aov_xlua/`, hướng dẫn triển khai
ở [AOV_XLUA_VI.md](AOV_XLUA_VI.md). Bảng GUI gốc giữ nguyên; request native
không trao đổi userdata/function/object array qua XLua.

Kiểm thử: server 69/69; client 23; baseline 18; codec 14; Swift Foundation
đọc cấu trúc gói đạt. Worker/D1 loopback thật đi hết signed login, đổi key,
refresh và revoke với key test riêng đã khóa. Native C#/IFix vẫn mô hình hóa,
không phải test game/iPad. Dry-run Worker đạt. **Đã deploy production** version
`c1ba4206-e4b8-48f1-91f5-dd41dd8b2333`, đăng ký release
`aov-5013-auth-v7-2b00350c18df` và qua smoke AOV thật: login/chữ ký, đổi key,
refresh, revoke. Smoke DFM thật qua chữ ký/download/hash/device binding,
refresh/revoke; stable giữ V20.10 `menu-09ef7d61-0312-4987-ab7a-3d1c9082408f`,
source SHA256 `2ed8584c693434988a702b868ebbc9af0acf00ee42b1362dab2fdb77642fde59`.
Hai key test đã khóa, các phiên admin đã logout; không đổi schema/secrets.
Các section V20.5 bên dưới là snapshot source cũ, không phải stable hiện tại.
Xem `reports/aov-xlua-v13-deployment.json` và hai báo cáo smoke đi kèm.

## Cập nhật hiện tại — V20.5, 10/12/2026 giờ Việt Nam

Kênh `stable` đã chọn `menu-05f7d97d-3f29-43cf-98a9-527095ccddc9`, nhãn
`NVHMOD V1 - V20.5 AIM HEAD NECK LEGS EXPOSED REGIONS`.
Vị trí ngắm chỉ còn Đầu, Cổ, Chân, Hở là dính. Cổ/Chân dùng xương thực;
chế độ tự chọn vùng yêu cầu tia kiểm tra từng điểm xác nhận không bị che,
không thay bằng LineOfSightTo toàn nhân vật, kể cả khi tắt aim_visible.
Vùng được xác nhận lại mỗi tick; quét xoay vòng có giới hạn truy vấn.
Giữ các sửa V20.4. Cấu hình Ngực/Bụng cũ tự chuyển về Đầu.

Kiểm tra: regions 153 assertion PASS, runtime 286 assertion trên source
và bytecode WASM PASS; UI, slider, prediction, recoil và adapter PASS.
Toàn dự án 61/64 PASS; 3 lỗi encrypted bootstrap cũ giống đối chứng V20.4.
Log `logs/test-aim-v20-5-project.log`. Production smoke PASS, hash source
đúng candidate, key thử đã khóa, không dùng key chủ. Chưa test chọn vùng
trên điện thoại. Reports `reports/engine-v20-5-*.json`. Giữ V20.4 để rollback;
không deploy Worker hoặc thay Entry. Scripts upload/activate đã đổi đồng
bộ sang V20.5; đổi version/report khi phát candidate tiếp theo.

## Mốc trước — V20.4, 10/12/2026 giờ Việt Nam

Kênh `stable` đã chọn `menu-6a3d7b38-a0d4-44a9-88f2-acd0e4a1b4b0`, nhãn
`NVHMOD V1 - V20.4 AIM RECOIL + PREDICTION STRENGTH + TOUCH SLIDERS`.
Thêm bù giật dọc trong AIM (mặc định tắt, góc bù 0–1,5 độ), mức dự đoán
chuyển động 0–200%, xử lý kéo/chạm cho mọi thanh số. AIM giữ hai cột;
nút bù giật và mức dự đoán nằm trong viewport, không cần cuộn.

Kiểm tra local bằng Node 24.22.1/Lua 5.3.6: recoil 25, prediction 27,
slider 38 assertion; runtime source/WASM 280 assertion; prepared UI,
interaction và adapter PASS. Toàn dự án 61/64 test PASS; 3 encrypted
bootstrap `bundle_v1` lỗi `corrupted precompiled chunk` tái hiện trên
snapshot HEAD chưa sửa. Log mới: `logs/test-aim-v20-4-controls-*.log`.
Production smoke xác nhận chữ ký/hash, RAM download, visible UserWidget
fixture, refresh/device binding/revocation và key thử đã khóa. Không dùng
key chủ; chưa kiểm tra điện thoại. Reports: `reports/engine-v20-4-*.json`.

Giữ V20.3 để rollback. Không deploy Worker, đổi secret/D1 hoặc thay Entry.
Nguồn module là 26 module hiện tại; các mục V16.5 bên dưới là lịch sử bàn
giao, không phải release đang active. Script upload/activate đã đổi đồng
bộ sang V20.4; phải đổi nhãn/report nếu phát candidate tiếp theo.

## Mục tiêu của chủ dự án

NVHMOD V1 là menu Lua cho Delta Force bản VN (DFVN). Branding NVHMOD, logo tròn NVH, giao diện cyber đỏ/đen/vàng giống ảnh menu cũ; chữ/nhãn của menu và ESP bằng tiếng Việt. Có các nhóm ESP, AIM, vật phẩm, FPS/camera, tính năng vũ khí/nhân vật, mod skin súng/dao/nhân vật.

Người dùng yêu cầu source Lua text cấp cao để tự phát triển: sửa trên file/module Lua, upload lên server, server biên dịch bytecode và lưu nhiều phiên bản, quản trị chọn bản phát. Không muốn source dạng opcode R/C/U/PC khó đọc. Menu gửi từ server sau đăng nhập, chạy trong RAM, không lưu menu/cache vào DFM.

Yêu cầu gần nhất: rà toàn source theo dump mới, bổ sung API có bằng chứng, sửa vòng đời khôi phục; mở menu phải có đầy đủ giao diện/nút ngay, kể cả lần đầu vào tab. Không chấp nhận trì hoãn dựng nút sau bấm hoặc giảm nhịp ESP để che chi phí menu.

## Trạng thái đã xác nhận

- Tên trong game vẫn **NVHMOD V1 / V1.0**. V16.x là số build phát triển, không phải đổi branding thành V16.
- Server active V16.5, release `menu-62261968-41d4-4662-bb85-88386872c3f3`, channel `stable`. Danh sách phiên bản được đọc lại từ API khi bàn giao, ở production/menu-versions-snapshot.json.
- Trước đó V16.4 `menu-8ff3391b-54bf-4852-afd1-def80b03c729` được giữ để quay lại. Snapshot có 11 phiên bản hiện được trả về.
- Client đang dùng `CHANNEL_V15`, login `LOGIN_PROGRESS_V17`; Entry duy nhất ở client-current/. Login bằng thao tác chủ động, có dán key/đăng nhập, hiển thị phiên bản có chữ ký và thanh tiến trình theo các bước/byte thực tế. Menu-only update không cần thay Entry.
- Source hiện có 25 module engine, 9 PNG, file ghép 554.077 byte; SHA256 `e652d23c152b254a580531b455eb1a42cd4b63cb97969306f9d7cfa3de3ad40c`.
- Bytecode core 251.036 byte; bundle adapter+core 258.239 byte, SHA256 `a2e9e7ff1bea9c708c2ed90585e15b62dd882cc13f452bc9df8a25862b23a515`.
- Worker deployment gần nhất cho adapter lease: `91b0dcc6-1618-4c70-81a1-e8c2fd417121` ở V16.4. V16.5 chỉ đổi source/menu, không redeploy Worker.
- 61/61 test project qua. Đã kiểm tra HTTPS production, chữ ký, payload hash, khởi động UserWidget bằng native fixture, ràng buộc thiết bị/refresh/thu hồi; key thử riêng được khóa. Không dùng key điện thoại thật.

## Những lỗi người dùng đã báo trước đây

Các bản thử trước có: đơ/văng sau chọn nhân vật hoặc login, clipboard/IME không bấm được, menu mất sau login, font tím/chồng chữ, kéo cuộn không chạy, ESP lệch và xương/FOV đứt, lag, vật phẩm/FPS/góc nhìn thứ ba/tính năng/skin dao và nhân vật chưa chạy. Người dùng muốn bố cục giống menu cyber cũ, không phải bảng cài đặt đơn giản. Các sửa dưới đây có fixture, nhưng **chưa có phản hồi điện thoại cho V16.5**, nên không được khẳng định những lỗi này đã hết ngoài thực tế.

Người dùng từng xóa toàn bộ DFM dẫn tới mất các file game/key cần thiết. Không hướng dẫn xóa cả DFM. Đường dẫn Android đã cung cấp: `/storage/emulated/0/Android/data/com.garena.game.dfvn/files/UE4Game/DeltaForce/DeltaForce/Saved/LuaDebug/LuaSource/DFM/`.

## Các mốc sửa đáng chú ý

| Mốc | Nội dung |
|---|---|
| V15/LOGIN_PROGRESS_V17 | Stable channel, upload source/compile/version selection, một Entry, menu tải RAM, tiến trình login và tên phiên bản |
| V16.1 | Canvas nằm trong UserWidget thật, ready sau mount, launcher ở sảnh và remount khi đổi world |
| V16.2–16.3 | Cyber assets, font/FSlateColor, viewport/DPI, line transform/FOV kín, nhận kéo cảm ứng/thumb, metadata/render budget |
| V16.4 | Dump GameItem/giá/GID/subpickups, FPS ở sảnh/readback, Blackboard camera, GPASC recoil/spread, descriptor dao theo MeleeWeaponID, FashionID/HeroServer, skin hai cột |
| V16.5 | Chuẩn bị cả 7 tab trước ready; cache cây UI; alias API/context/out-array; vòng đời backup/restore và preview skin |

Chi tiết V16.5 nằm ở ../menu/engine_source/SOURCE_AUDIT_V16_5.md: không tạo widget khi mở/đóng, lần đầu vào tab, đổi mục/phân trang skin; giữ backup khi restore native lỗi; không restore ngoại hình cũ lên object game tái dùng; footer/log rõ trạng thái.

## API dump và giới hạn

references/game-lua-dump/ có 3.582 file, là Lua dựng lại từ Slua closures, thiếu top-level/upvalue và phần định nghĩa C++. Không thực thi nguyên bộ dump.

Audit V16.5: 283 vị trí gọi literal, 172 tên API; 108 tên có dấu vết dump, 49 ở reference cũ, 15 cần native runtime. Có 13 vị trí tên động chưa phân giải tự động. Tên có trong dump không chứng minh đủ chữ ký/đối số/hiệu ứng. API_AUDIT_V16_5.json có file/dòng đối chiếu.

Source hiện tại là **bản viết lại có cấu trúc**, không phải source tác giả V11 lấy lại nguyên tên/logic 100%. Không nhúng core cũ trong engine mới. menu/editable giữ bản dịch opcode để tham khảo, không dùng làm source phát triển chính.

## Việc tiếp theo

Không còn sửa local chưa upload ở mốc V16.5. Yêu cầu tiếp theo cần bắt đầu từ phản hồi kiểm tra trên máy:

1. Đăng nhập lại lấy đúng V16.5, kiểm tra mở launcher và lần đầu từng tab đã đủ nút, kéo nội dung/thumb.
2. Đo lag bằng window_average_ms/window_max_ms/profile_*; max_frame_ms là đỉnh từ khởi động, không đại diện mọi frame. Không hạ toàn runtime để che chi phí.
3. Kiểm tra ESP box/xương/FOV/nhãn ở viewport thật; vật phẩm, FPS/readback/camera, vũ khí và skin từng loại. Đối chiếu log với API thực tế, không tự đoán signature.
4. Nếu có lỗi, sửa module tương ứng, thêm fixture có ý nghĩa cho nguyên nhân, build/test, upload candidate mới và chọn phiên bản theo hướng dẫn server. Giữ rollback.

Log cần: `NVHMOD_ENGINE_STATUS.txt`, `NVHMOD_V1_STATUS.txt`, `NVHMOD_LICENSE_STATUS.txt`; không yêu cầu/gửi key hoặc token trong log. Câu hỏi log cũ chưa trả lời không phải blocker cho việc tiếp tục đọc source.

## Bảo vệ/cấp phép hiện tại

Hạn key từ lần kích hoạt thành công đầu tiên. Cloudflare D1 quản lý key/thiết bị/phiên; challenge và RS256, public key ghim trong Entry. Giới hạn thiết bị theo ID cài đặt và hash ID native khi có; không lấy IMEI/serial và không phải chứng thực phần cứng. Không có bot Telegram. Người kiểm soát thiết bị và có phiên hợp lệ vẫn có thể đọc dữ liệu trong bộ nhớ; không hứa chống dump/crack tuyệt đối.
