# V16.4 — bổ sung từ dump game

Đầu vào: `DFM - New Update Lua.rar`, 3.582 file thường. Chỉ đọc làm dữ liệu tham khảo, không chạy nguyên bộ dump. Header của dump ghi rõ phục dựng từ live Slua closures; có alias, `_UPVALUE*` và thiếu top-level/C++ implementation.

| Phát hiện từ dump/bản gốc | Bổ sung vào engine |
|---|---|
| Game dùng `LuaTickController:Get():RegisterTick(self)` | Scheduler và adapter giữ self khi lấy singleton; vẫn kiểm tra phiên khi dispatch và dọn owner khi hết phiên |
| LobbyDisplayModule đặt `t.maxFPS` qua GameInstance/nil và đọc lại | FPS chạy cả sảnh chưa có pawn, xác nhận cvar sau ghi và thử lại khi game trả cap về |
| Mode thực nằm ở Blackboard.CameraMode/GPCameraMode | Đọc GetbUnderFPPMode, đổi trên mode object, lưu/khôi phục mode và FOV thực |
| Giá/Quality không luôn nằm trong PickupItemInfo | Đọc GameItem, ItemPriceTable, ItemConfigTool; ItemIDUtil; ItemGid → ItemBase.GetSingleSellPrice; sub-pickup có out argument |
| Dao cần descriptor theo MeleeWeaponID | Nhánh AssembleWeaponDataLibrary riêng, full descriptor, cho chọn loại dao khác khi đang cầm dao; rollback/restore descriptor gốc |
| Hero ID có nguồn Server, skin dùng FashionID | HeroServer dự phòng, FashionID danh mục, giữ ID gốc và chuỗi cập nhật fashion/OnRep |
| Hệ số recoil còn nằm ở GPASC attribute set | GPAttributeSetOther; đọc/ghi hệ số native và BaseValue/CurrentValue khi có; local weapon/proxy; giữ giá trị gốc |
| Spread có WeaponFuncComponentSpread.FireSpreadMethod | Giữ reference, gỡ theo tùy chọn và khôi phục khi tắt; không coi sửa bảng là xác nhận hiệu quả bắn |
| Box trước suy từ height*.45 | Dùng capsule half-height/radius, chiếu các góc, box bằng Border thẳng để giảm transform |

Vẽ ESP tối đa 60Hz, giữ phần thời gian dư để không tụt nhịp xuống nửa tốc độ khi FPS game nằm giữa các mốc; bỏ chế độ hạ cả runtime xuống 20/30Hz. Quét actor/metadata theo nhịp riêng; vẫn có hạn mức số mục tiêu, bộ xương và nhãn để tránh tăng việc không giới hạn. Tô màu cache cấu hình để giảm ghi tham số vật liệu lặp lại.

UI giữ ảnh/khung cyber NVHMOD. Tab skin chia danh mục và điều khiển hai cột, chọn từng dòng với ID, phân trang, dán/áp dụng ID, khôi phục hiện tại/tất cả và bàn phím nội bộ. Chữ dài được giảm font thực thay vì chỉ scale widget bị clip.

## Kiểm tra

- `tests/dump_api_test.lua`: 24 điều kiện cho singleton có self, FPS sảnh/readback/thất bại giả, mode object, metadata/GID/subpickup, dao khác loại/restore, FashionID/HeroServer, capsule bounds, GPASC/spread và khôi phục.
- `tests/adapter_test.lua` bắt buộc Get có self và kiểm tra thu hồi phiên/gỡ tick.
- Bộ test project còn kiểm tra compiler, bundle, xác thực, thiết bị, callback, UI và các nhóm chức năng.
- Bản gốc bytecode vẫn giữ để rollback; test build legacy so sánh phần core, đồng thời cho phép adapter được bảo trì.

Chưa chạy trực tiếp trên điện thoại. Dump không cung cấp đầy đủ ABI native; việc test gọi đúng mock không xác nhận hình vẽ, hiệu quả bắn, camera hay skin đã hoạt động trên mọi bản game. Cần đối chiếu `NVHMOD_ENGINE_STATUS.txt` trong trận: build V16_4, scheduler, render_hz, profile_*, camera/items/skin/weapons và last_error.
