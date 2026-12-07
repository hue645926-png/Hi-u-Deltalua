ĐỐI CHIẾU DUMP LUA GAME — NVHMOD

Archive: DFM - New Update Lua.rar
3.582 file thường, 5.359 mục gồm cả thư mục, tổng kích thước giải nén theo archive 37.161.231 byte.
Đã đọc như dữ liệu tham khảo; không chạy các file dump.

1. Vật phẩm
DFM/StandaloneLua/BusinessTool/StructTool/ItemConfigTool.lua:
- GetItemConfigById(id): bảng GameItem, khóa chuỗi tostring(id).
- GetItemQuality(id): config.Quality.
- GetItemValueById(id): bảng ItemPriceTable, row.Price.
DFM/Business/DataStruct/ItemStruct/ItemBase.lua:
- GetSingleSellPrice(): Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(self).
DFM/Business/ServerCenter/LootingServer.lua:
- _nearbyPickupMapping, _slotItemMap, GetItemDataByGid.
Sai sót V16.3: chỉ đọc Price/Value/Quality trực tiếp từ pickup; khi không có, giá mặc định 0 và quality1, bị loại bởi min10000 và bộ lọc trắng mặc định tắt. Có thể bật vẽ nhưng không hiện gì. Cần nối metadata game, hỗ trợ sub-pickups, cache theo ID/GID thay vì mô tả lại mọi actor.

2. Skin dao
DFM/StandaloneLua/BusinessTool/WeaponHelperTool.lua:GetWeaponDescriptionFromSkinID:
- MeleeWeaponSkinDataTable:GetRowField(skinID, SkinApperaranceId).
- MeleeWeaponID -> UAssembleWeaponDataLibrary.GetWeaponDescFromWeaponID(meleeWeaponId).
- weaponDescription:SetSkin(skinID,0).
Sai sót V16.3: dùng clone descriptor súng chung cho dao và kiểm tra owner cứng; chưa có pipeline mô tả riêng khi đổi loại dao.

3. Ngoại hình nhân vật
DFM/Business/Module/RangeModule/Logic/RangeEquipLogic.lua:InitCharacter:
- InGameController:Get():GetGPCharacter().
- Server.HeroServer:GetCurUsedHeroId(), GetFashionSuitIdByHeroId(heroId).
- CharacterFashionComponent:UpdateUsingHeroFashionData(heroId,fashionAvatarId,flags...).
- currentCharacterHeroID=heroId; OnRep_CharacterAvatarID().
HeroHelperTool đọc FashionID khi tra danh mục.
Sai sót/thiếu V16.3: chỉ lấy hero từ component, thiếu nguồn HeroServer; áp dụng trước khi SetCurrentClientCharacterAvatarID và chưa giữ đủ chuỗi cập nhật/khôi phục gốc. Cần kiểm chứng theo context sảnh/trận, không chỉ fixture cũ.

4. FPS
_globals/LobbyDisplayModule.lua:
- UKismetSystemLibrary.GetConsoleVariableFloatValue(t.maxFPS).
- UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), command, nil).
V16.3 chỉ gọi camera:update khi có snapshot nhân vật; FPS vì vậy bị chặn ở sảnh không có pawn. Chưa đọc lại giới hạn sau khi ghi; đang dùng world/controller thay cho context instance/nil của game. Cần tách FPS khỏi điều kiện pawn và xác nhận giá trị sau ghi.

5. Tick/độ mượt
_globals/LuaTickController.lua: RegisterTick(self, luaClassIns, interval), LateUpdate(luaClassIns,dt), weak-key owners.
Nhiều module game gọi LuaTickController:Get():RegisterTick(self).
V16.3 gọi Get theo dạng tĩnh, cả trong scheduler và SDK adapter. Cần kiểm chứng hỗ trợ dấu hai chấm có self; nếu mất native tick sẽ chỉ còn Timer. Adapter phải giữ điều kiện phiên khi sửa.
V16.3 còn ép toàn runtime30Hz/hạ20Hz. Cần tách render theo native tick khỏi discovery/metadata chạy chậm; không dùng làm chậm menu hoặc giảm nhịp overlay để gọi là tối ưu ESP.

6. Box và góc nhìn
Bản gốc menu dùng capsule half-height, bone/socket bounds và camera mode object ở Blackboard.CameraMode/GPCameraMode, GetbUnderFPPMode. V16.3 box suy rộng từ height*.45 và một chân nên chưa bám đủ silhouette; camera gọi actor và đòi getter mode mà game có thể đặt trên object khác. Dump này không chứa toàn bộ định nghĩa C++ của capsule/camera nên vẫn cần xác nhận native runtime.

GIỚI HẠN
Dump ghi rõ canonical reconstruction from live Slua closures. Có _UPVALUE* và alias hàm trùng; thiếu lệnh top-level, tên local/comment gốc. Không phải bộ source có thể require/chạy nguyên vẹn, không phải xác nhận tương thích đầy đủ của C++ ABI. Nó hữu ích để xác định đường gọi/bảng/thứ tự xử lý. Không được coi test fixture là bằng chứng đã hết lỗi trên điện thoại.

TRẠNG THÁI
Chỉ hoàn tất kiểm tra/đối chiếu dump ở bước này. Chưa thay bản server dựa trên dump; stable vẫn V16.3. Các sửa chức năng/hiệu năng/UI theo yêu cầu trước vẫn cần hoàn tất và kiểm tra theo bằng chứng mới.


Original attachment path: /workspace/attachments/785f6e2f-3e66-4b84-aaee-27c4081642cc/DFM - New Update Lua.rar
Extracted: /workspace/work/nvhmod-licensing/.state/game-dump-new/DFM - New Update Lua
Earlier original menu decoded-reference: .state/original-reference-readable.lua.txt
No Lua edits or deployments this turn. Pending async question: current V16.3 ENGINE_STATUS in match with loot/third_person enabled.
