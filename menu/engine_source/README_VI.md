# NVHMOD V1 — source engine đọc và sửa

## V20.5 — Đầu, Cổ, Chân, Hở là dính

Vị trí ngắm chỉ còn bốn mục trên. Cổ và Chân dùng điểm xương thực; Chân
xét đùi, cẳng chân và bàn chân hai bên trong FOV. **Hở là dính** kiểm tra
riêng các điểm đầu/cổ/thân/tay/chân qua `LineTraceSingle`; kết quả phải là
`true` (tia xác nhận không bị che). Thiếu trace hoặc kết quả không rõ thì
không chọn điểm đó, không dùng `LineOfSightTo` toàn nhân vật làm bằng
chứng một vùng đang hở. Chế độ này vẫn check từng điểm khi tắt công tắc
Kiểm tra vật cản chung. Tên chế độ không phải cam kết viên đạn luôn trúng.

Quét xoay vòng tối đa 64 cặp nhân vật/xương, 32 phép chiếu và 8 truy vấn
vật cản mỗi lần chọn đa vùng. Giữ vùng hợp lệ 0,12 giây để tránh nhảy
liên tục, nhưng đọc lại điểm xương và check tia mỗi tick; vật cản đóng lại
hoặc kết quả không rõ sẽ bỏ vùng đó ngay. Tôn trọng FOV, tầm, đồng đội,
bot và ưu tiên mục tiêu hiện có. Dự đoán chuyển động dùng điểm vùng đã
chọn. Cấu hình cũ `chest`/`abdomen` chuyển về `head` qua Settings.assign.

Chẩn đoán: `aim_region`, `aim_region_queries` trong log engine. Kiểm tra
riêng `tests/aim_regions_test.lua` dùng native fixture; chưa xác nhận
API/kênh va chạm và hiệu quả chọn vùng trên điện thoại. Preview fixture:
`handoff/previews/aim-v20-5-regions-preview.png` từ root repo.

Đã phát trên `stable`: `menu-05f7d97d-3f29-43cf-98a9-527095ccddc9`, giữ
V20.4 để rollback. Regions 153 assertion PASS; runtime source/WASM 286
assertion PASS; toàn dự án 61/64 PASS với 3 lỗi bootstrap mã hóa cũ đã có
đối chứng. Signed production smoke/visible UI fixture PASS; key thử đã
khóa. Reports: `handoff/reports/engine-v20-5-*.json`; log project:
`handoff/logs/test-aim-v20-5-project.log`, tính từ root repo. Chưa test chọn
vùng trên điện thoại; đăng nhập lại để nhận V20.5, không cần thay Entry.

## V20.4 — bù giật dọc, mức dự đoán và kéo thanh chỉnh

Tab AIM giữ bố cục hai cột. Nút **Bù giật dọc khi bắn** và góc bù ở nhóm
**BÙ GIẬT KHI AIM**, cột phải. Thanh **Mức dự đoán (%)** ở dưới công tắc
**Dự đoán chuyển động**, cột trái: 0% không dẫn trước, 100% dùng thời gian
bay tính từ khoảng cách/tốc độ đạn, 200% tăng hệ số lên hai lần; thời gian
dẫn trước luôn chặn ở 2 giây. Đây không phải tỉ lệ trúng hay độ chính xác.
Thiếu vận tốc mục tiêu hoặc tốc độ đạn thì giữ điểm ngắm chưa dự đoán và
ghi lý do tại `aim_prediction` trong `NVHMOD_ENGINE_STATUS.txt`.

Các thanh số dùng chung xử lý kéo/chạm, lượng tử hóa theo step của từng
tùy chọn; giữ nút cộng/trừ. Hit-test tính cả DPI, tỷ lệ menu và vị trí cuộn,
ưu tiên kéo thanh trước cuộn nội dung, không tạo widget khi tương tác.
Kiểm tra riêng ở `tests/slider_test.lua` và `tests/aim_prediction_test.lua`.
Preview fixture: `handoff/previews/aim-v20-4-controls-preview.png` từ root repo;
đây là mô phỏng bố cục, không phải ảnh kiểm tra trên điện thoại.

Thêm `aim_recoil` (mặc định tắt) và `aim_recoil_degrees` (mặc định 0,5 độ,
giới hạn 0–1,5 độ, bước 0,1) trong tab AIM, nhóm **BÙ GIẬT KHI AIM**.
Mức này là độ lệch pitch của góc đích trước khi làm mượt, không cộng dồn
theo frame và không phải phần trăm recoil đã đo. Chỉ áp dụng khi AIM có
mục tiêu và xác định đang bắn. ADS đơn thuần hoặc trạng thái bắn không rõ
không kích hoạt bù. Không áp dụng cho Theo dõi đạn; tạm ngưng khi Không
giật hoặc Chống rung đang bật để tránh tác động chồng nhau.

Ưu tiên trạng thái bắn native hiện có. Khi thiếu trạng thái native,
`GetCurAmmoCount` (có lời gọi trong dump WeaponHelperTool) và các đường đọc
đạn dự phòng chỉ suy ra bắn sau một mẫu giảm đạn, giữ tối đa 0,22 giây.
Mẫu đầu, nạp đạn, đổi súng/pawn/controller/world không kế thừa phát bắn cũ.
`aim_recoil` và `aim_fire_api` trong `NVHMOD_ENGINE_STATUS.txt` giúp kiểm tra
đường đang dùng. Không sử dụng dữ liệu biểu đồ recoil làm góc camera.

Kiểm tra hồi quy riêng: `lua5.3 tests/aim_recoil_test.lua` từ thư mục này;
được chạy trong `tests/readable-engine.test.mjs`. Native trong test là mock,
chưa xác nhận mức bù, chiều góc hoặc hiệu quả trên điện thoại. V20.4 đã
upload/activate trên `stable`, release `menu-6a3d7b38-a0d4-44a9-88f2-acd0e4a1b4b0`.
Đăng nhập lại để nhận bản mới; giữ V20.3 để rollback, không cần thay Entry.

Trên Windows, bật `PYTHONUTF8=1` khi chạy `python3 build.py` để đọc source
tiếng Việt đúng UTF-8.

Kết quả local 10/12/2026 (Node 24.22.1, Lua 5.3.6): test riêng bù giật
25 assertion PASS; prediction 27 assertion PASS; slider 38 assertion PASS;
runtime 280 assertion PASS trên source và bytecode WASM;
prepared UI, renderer, interaction và adapter PASS. Bộ project 64 test:
61 PASS, 3 FAIL tại encrypted bootstrap `bundle_v1` với lỗi
`corrupted precompiled chunk`. Ba lỗi tái hiện trên snapshot Git HEAD chưa
có thay đổi bù giật. Log nằm ở `handoff/logs/test-aim-v20-4-*.log` tính từ
root repo. Signed production smoke/visible UserWidget fixture đã qua và
key thử đã khóa; chưa chạy điện thoại. Reports ở `handoff/reports/engine-v20-4-*.json`.

Bản viết lại bằng Lua cấp cao, gồm **25 module** có tên hàm, biến và luồng xử lý theo vai trò. Mỗi nhóm tính năng có triển khai riêng. Không có thanh ghi R/C/U, nhãn PC, máy ảo opcode hoặc lõi V11 dạng bytecode ẩn trong các module.

V16.5 rà lại 25 module và chuẩn bị menu đầy đủ trước khi hiển thị:

- Dựng sẵn cả 7 tab, gán ảnh và đo chữ trong lúc SDK còn ở giai đoạn khởi tạo. Cây UI giữ Hidden để native vẫn tính layout. Chỉ bật runtime.ready và hiển thị khi hoàn tất; ảnh không gán được dùng fallback hoàn chỉnh.
- Mở/đóng, lần đầu chuyển tab, đổi mục skin và phân trang tái dùng widget đã có. Không chạy coroutine dựng lại nút sau khi bấm. Dữ liệu danh mục skin vẫn cập nhật theo nhân vật/vũ khí hiện tại.
- Bổ sung enum BreastPlate/Bag, đường dẫn ItemHelperTool đúng, nguồn InGameController:Get():GetGPCharacter, và xử lý native trả boolean kèm out-array. Cache tên/bảng và đồng bộ world trước khi chuẩn bị danh mục.
- Giữ bản gốc khi khôi phục skin, vật liệu, scale, camera, recoil hoặc spread lỗi; khôi phục patch chỉ chạm scope yêu cầu. Giữ reference đến lúc khôi phục xong. Không khôi phục nhầm hero/vũ khí cũ khi game tái dùng object.
- Nhánh ngoại hình ở sảnh: dùng preview context riêng; nếu chưa có actor, lựa chọn nhân vật được lưu chờ áp dụng. Khôi phục đúng mục đang chọn và hủy lựa chọn chưa áp dụng. Nạp lại config cập nhật được các dòng skin có sẵn.
- Footer từng tab hiện trạng thái nhóm tính năng; log có ui_prepared/ui_all_ready và tình trạng API bắn/ADS.

Xem **SOURCE_AUDIT_V16_5.md**, **API_AUDIT_V16_5.json** và tests/prepared_ui_test.lua. Bảng API ghi nơi tìm thấy tên trong dump/lõi cũ, tách tên cần xác nhận native runtime. Có tên trong dump không phải chứng nhận chữ ký C++ hoặc hiệu ứng trên điện thoại. Không thực thi nguyên bộ dump.

V16.4 bổ sung theo dump Slua game (3.582 file, đọc làm dữ liệu tham khảo):

- Vật phẩm: GameItem/ItemPriceTable, ItemConfigTool, ItemIDUtil, giá động theo GID và GetSingleSellPrice; GetSubPickups có đối số out theo dump. Không gán độ hiếm chưa biết thành màu trắng rồi âm thầm lọc hết.
- Dao: danh mục dao có thể chọn mẫu thuộc loại dao khác khi đang cầm dao; dựng descriptor theo MeleeWeaponID bằng AssembleWeaponDataLibrary rồi áp dụng đầy đủ, có bản gốc để khôi phục. Nhân vật dùng FashionID và nguồn HeroServer dự phòng.
- FPS hoạt động cả sảnh chưa có pawn, dùng instance/nil theo game và đọc lại giới hạn sau ghi. Camera dùng Blackboard.CameraMode/GPCameraMode và trạng thái GetbUnderFPPMode; giữ mode/FOV gốc.
- Sửa singleton Get có self trong scheduler và adapter cấp phép; vòng vẽ tối đa 60Hz, bỏ hạ toàn runtime xuống 20/30Hz. Quét metadata vẫn chạy theo nhịp riêng. Box tính từ capsule; khung chữ nhật dùng Border thẳng, tránh transform từng cạnh.
- Vũ khí: bổ sung attribute set GPASC/GPAttributeSetOther, native WeaponFuncComponentSpread và các cấu hình local ở proxy. Dữ liệu gốc/đối tượng spread được giữ để khôi phục. Tô màu chỉ ghi tham số khi tùy chọn đổi.
- Tab skin chia danh mục/điều khiển hai cột; nút chọn theo từng dòng, ID, khôi phục hiện tại/tất cả, bàn phím nội bộ, phân trang và mẫu màu. Giảm font thực khi chữ dài để tránh chữ bị cắt trước khi render scale.

Những thay đổi này đã có kiểm tra gọi API bằng fixture theo đường gọi trong dump. Chưa xác nhận trên thiết bị thật; C++ ABI, dữ liệu và quyền camera/skin có thể khác theo bản game. Không coi một lệnh native trả về thành công là bằng chứng hiệu ứng trong trận đã đúng.

V16.3 sửa các lỗi từ log/ảnh V16.2 trên điện thoại:

- TextBlock nhận FSlateColor đúng kiểu, tránh trường hợp lệnh thành công nhưng chữ thành tím. Không xuống dòng nhãn tab; đo GetDesiredSize và thu nhỏ chữ vượt ô. Toggle có nhãn và nút cùng hàng; trang ít nhóm dùng toàn chiều rộng.
- Canvas nội dung cắt phần ngoài khung; kéo nội dung hoặc thanh cuộn đều hoạt động qua delegate lẫn polling cảm ứng. Thao tác kéo không phát sinh bấm nhầm tùy chọn.
- Căn menu, tâm FOV và đường kẻ theo viewport đầy đủ. Fixture dùng đúng số đo log: viewport 2312×1080, DPI .75, Canvas mẫu 3082.67×1011.90. Canvas mẫu thấp hơn viewport không còn kéo lệch tâm menu/FOV.
- Dựng/gỡ UI theo lát khoảng 1.5 ms hoặc 40 thao tác, chuyển byte PNG theo lát khoảng 1 ms; lời gọi giải ảnh native cuối cùng không thể ngắt giữa chừng. Mỗi nút dùng ảnh mặt nút thay cho hàng chục Border.
- Đổi geometry thành ma trận cache, không gọi geometry cho từng khớp. Metadata nhân vật/vật phẩm cập nhật vòng tròn có hạn mức; dùng đúng GetHealthMAX/GetHealthMax và FName xương. Giới hạn tạo widget mới, số nhãn và số xương vẽ để giảm công việc mỗi khung. Nhãn ESP màu trắng; đường/khung vẫn có màu theo loại mục tiêu.

Giữ sửa renderer và bộ ảnh cyber từ V16.2: shell/hero/card/nav, khung thiết kế 1280×850, tổng quan, thao tác nhanh, nav đỏ và logo NVH tròn. Đường vẽ dùng SetRenderTransformAngle; test tính đầu mút và vòng FOV kín. Projection có nhánh pixel/DPI; Image truyền đủ bMatchSize và giữ fallback khi gán texture thất bại. Đây là kiểm tra bằng fixture/native API giả lập, chưa phải xác nhận hình vẽ chính xác hoặc hết lag trên điện thoại.

V16.1 trước đó đã sửa CanvasPanel chưa được đặt trong UserWidget. Chỉ báo runtime_ready sau khi owner lên viewport và menu có bố cục. Lần đầu tự mở cửa sổ; nút NVHMOD luôn hiện cả ở sảnh chưa có nhân vật. Chuyển world sẽ gắn lại owner. Các lỗi/pha gắn UI được ghi vào NVHMOD_ENGINE_STATUS.txt.

Đây là bản viết lại dựa trên API/chức năng đã đối chiếu ở V11/DFVN. Tên biến do chúng tôi đặt theo vai trò; không phải source gốc của tác giả đã lấy lại nguyên tên/comment. Mã chương trình mới không phụ thuộc lõi nhị phân cũ.

## Sửa ở đâu

| Phần | File |
|---|---|
| Khởi tạo, tick, dọn dẹp | nvhmod/app.lua |
| Giá trị mặc định, nhãn tiếng Việt, giới hạn | nvhmod/settings.lua |
| API UE/SLua, import lớp, thuộc tính | nvhmod/engine/bridge.lua |
| World, controller, nhân vật và súng đang cầm | nvhmod/engine/context.lua |
| Nhân vật, máu, đội, bot, tên xương | nvhmod/engine/entities.lua |
| Tọa độ màn hình | nvhmod/engine/projection.lua |
| Danh mục skin, tên/ID, mẫu màu | nvhmod/engine/skin_catalog.lua |
| ESP, trang bị, xương, radar, bộ đếm | nvhmod/features/esp.lua |
| Ngắm, mục tiêu, dự đoán, theo dõi đạn | nvhmod/features/aim.lua |
| Không giật, gom đạn, chống rung | nvhmod/features/weapons.lua |
| Vật liệu màu, depth flag, kích thước | nvhmod/features/characters.lua |
| Vật phẩm, giá trị, độ hiếm, hộp xác | nvhmod/features/items.lua |
| Áp dụng/lưu/khôi phục/áp dụng lại skin | nvhmod/features/skins.lua |
| FPS, góc nhìn thứ ba, FOV, hiện tay | nvhmod/features/camera.lua |
| Bố cục, tab, nút, bàn phím ID | nvhmod/ui/menu.lua |
| Widget, góc bo, font, sự kiện | nvhmod/ui/widgets.lua |
| UserWidget sở hữu Canvas, nạp lớp, gắn viewport và đổi world | nvhmod/ui/viewport.lua |
| Pool chữ/đường kẻ, vẽ hộp/vòng tròn | nvhmod/ui/renderer.lua |
| Touch/mouse/DPI/chống bấm lặp | nvhmod/ui/input.lua |
| Cấu hình và lựa chọn skin | nvhmod/runtime/config.lua |
| Giá trị gốc và khôi phục thuộc tính | nvhmod/runtime/patches.lua |
| Một tick chính, Timer dự phòng | nvhmod/runtime/scheduler.lua |
| Tài nguyên, chuyển PNG theo từng lát | nvhmod/runtime/resources.lua |

Luồng chính đọc trực tiếp trong App:tick: cập nhật context → nhận input → lấy nhân vật → ESP/ngắm/vũ khí/skin/camera → báo trạng thái. API trả lỗi được ghi trạng thái, không báo thành công giả.

```mermaid
flowchart LR
  Login[SDK xác thực key] --> Factory[Factory menu trong RAM]
  Factory --> App[App / một LateUpdate]
  App --> Context[World / nhân vật / vũ khí]
  Context --> Features[ESP / ngắm / vũ khí / skin / vật phẩm]
  Features --> Renderer[Widget pool]
  App --> Menu[Giao diện / hàng đợi hành động]
  Menu --> Config[Cấu hình và lựa chọn]
  Lease[Phiên hết hạn] --> Stop[Stop / gỡ tick / khôi phục / thả ref]
```

## Ghép và dùng trên server

1. Sửa các file trong nvhmod/. Ảnh logo NVH tròn nằm ở assets/logo.png.
2. Chạy `python3 build.py` trong thư mục project này.
3. File ghép là **dist/NVHMOD_MENU_SOURCE.lua**. Nó vẫn là Lua text; build.py chỉ ghép module và PNG, không biên dịch hay mã hóa logic.
4. Web quản trị → **Lua menu** → tải file đó lên, đặt tên phiên bản. Server biên dịch thành bytecode và lưu source/phiên bản.
5. Chọn **Sử dụng bản này** rồi đăng nhập lại game để nhận bản đã chọn. Có thể chọn lại mốc ổn định trước đó.

Có thể sửa trực tiếp file ghép rồi upload khi dùng điện thoại. Lần chạy build.py sau sẽ tạo lại file ghép từ các module; hãy giữ thay đổi ở module khi phát triển lâu dài.

Client cần CHANNEL_V15 trở lên. Bộ nạp vẫn chỉ là BusinessEntrance/EntranceFlow.lua; không chép thư mục source này vào game. Key, ID thiết bị, thời hạn và máy chủ cấp phép dùng luồng hiện có. Menu nhận sau xác thực và chạy trong RAM.

Trong project đầy đủ, SDK đăng nhập/HTTP/input/crypto ở lua/, backend ở src/, web ở public/. File menu V16 dùng adapter cấp phép có sẵn trên server.

## Các nhóm đã triển khai

- ESP: đường kẻ, khung, máu, xương thật từ mesh, tên, khoảng cách, đội, vũ khí/trang bị/đặc vụ; lọc bot/đồng đội; radar; bộ đếm NGƯỜI/BOT. Hộp xác được quét cùng nhóm vật phẩm. Widget mới mỗi frame có giới hạn.
- Ngắm: khi bắn/mở kính, chọn đầu/ngực/bụng, ưu tiên tâm/khoảng cách/máu, vật cản, lọc bot, dự đoán vận tốc. Theo dõi đạn chỉ xét projectile của nhân vật local, có xác suất và giữ tốc độ đạn.
- Vũ khí: trường recoil/spread/shake đã biết và scale native khi có API; theo dõi giá trị gốc theo từng thuộc tính, khôi phục có phân lớp. Thiếu bảng được thử lại có nhịp.
- Nhân vật: vật liệu động, màu/độ sáng/đậm, depth flag, scale; giữ vật liệu và scale gốc để khôi phục.
- Skin: danh mục súng/dao/nhân vật từ game; nhập/dán ID; màu/mẫu, seed/độ mòn; clone descriptor; RefreshConfigs(true, 0) ở nhánh DFVN; rollback khi refresh lỗi; lưu lựa chọn sau thành công; áp dụng lại khi đổi súng/nhân vật/cảnh hoặc game trả skin về mặc định. Mở danh mục và dán ID không tự chọn skin.
- FPS/camera: giới hạn FPS, góc nhìn thứ ba, FOV; giữ giá trị gốc. Hiện tay dùng OwnerNoSee trên mesh khi API có sẵn.
- UI: menu nổi NVHMOD V1, đỏ/đen/vàng, góc vát, logo tròn, hiệu ứng quét; card chia cột/cuộn bằng kéo nội dung/thanh cuộn; nhãn tiếng Việt; nhập ID bằng bàn phím nội bộ, không gọi IME Android.
- Vòng đời: một tick chính; hành động input xếp hàng; chuyển cảnh bỏ context cũ; hết phiên dừng app/gỡ callback/khôi phục thay đổi. Lựa chọn tại DFM/NVHMOD_ENGINE_CONFIG.json.

## Kiểm tra và giới hạn

```
lua tests/engine_test.lua
lua tests/runtime_test.lua
lua tests/viewport_test.lua
lua tests/render_test.lua
lua tests/interaction_test.lua
lua tests/dump_api_test.lua
lua tests/prepared_ui_test.lua
```

Mô phỏng kiểm tra đối số native, lựa chọn/rollback/reapply skin, không sửa đạn người khác, vật cản, khôi phục giá trị gốc, tất cả tab, JSON config, bàn phím ID và gỡ delegate/ref. Project đầy đủ kiểm tra thêm WASM compiler, adapter cấp phép và bộ nạp một file qua HTTP/token có chữ ký.

**Chưa kiểm thử trực tiếp trên điện thoại.** Không khẳng định từng hành vi giống 100% bytecode V11 cũ. Binding của game có thể khác: nguồn actor/TArray, trạng thái bắn/ADS, enum trang bị, giá/độ hiếm, material và fashion/descriptor API cần đối chiếu trên DFVN đang dùng. Thiếu API/bảng có trạng thái “chưa khả dụng”; đó không phải xác nhận tính năng hoạt động. Tên người chơi/vật phẩm lấy từ dữ liệu game; nhãn do menu tạo là tiếng Việt.

Khi test, xem DFM/NVHMOD_ENGINE_STATUS.txt. max_frame_ms là đỉnh từ khi khởi động, không phải thời gian mỗi khung. window_average_ms/window_max_ms đo cửa sổ báo cáo gần nhất; ui_build_slice_ms và texture_slice_ms tách việc khởi tạo. profile_* chỉ ra nhóm tốn thời gian/lời gọi native. Các dòng template_canvas/viewport_center/projection, text_color_mode/font_error và scroll/scroll_drags hỗ trợ đối chiếu tọa độ, chữ và nhận kéo. Không gửi key/token trong log. Các bản cũ trên server được giữ để quay lại.

Hạn mức hiện tại: vẽ tối đa 24 nhân vật, 6 bộ xương gần nhất, 32 nhãn vật phẩm; tạo tối đa 8 widget vẽ mới mỗi tick. Vòng cập nhật tối đa 60 Hz, không tự hạ toàn bộ vòng vẽ theo CPU; metadata tối đa 12 nhân vật và 8 vật phẩm mỗi tick. Đây là hạn mức công việc, không phải số FPS đo được trên điện thoại.
