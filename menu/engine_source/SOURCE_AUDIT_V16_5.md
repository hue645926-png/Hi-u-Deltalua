# NVHMOD V1 — rà source V16.5

Đã rà 25 module Lua của engine hiện tại và đối chiếu tên API với bộ dump mới gồm 3.582 file. Đây là source viết lại có logic đọc được, không phải khôi phục nguyên vẹn source V11. Không thực thi bộ dump.

## Menu hiện đủ trước khi mở

- Chuẩn bị sẵn cây widget của cả 7 tab, font, ảnh, danh mục và các dòng skin trong giai đoạn khởi tạo sau đăng nhập.
- Giữ UI ở trạng thái Hidden để native tính layout. Chỉ báo `runtime.ready` và cho mở menu khi chuẩn bị xong; nếu ảnh không gán được thì hoàn tất bằng giao diện dự phòng.
- Mở/đóng, lần đầu chuyển tab, chuyển mục skin và phân trang dùng lại widget đã có. Chỉ thay chữ, dữ liệu, trạng thái chọn và vị trí cuộn; không dựng thêm nút sau thao tác.
- Nhận input chỉ trên tab đang hiển thị. Giữ vị trí cuộn riêng và cập nhật các dòng sau khi nạp cấu hình.

Vẫn có thời gian khởi tạo một lần trong luồng đăng nhập. Các thao tác native được chia lát để tránh dồn toàn bộ công việc vào một khung. Thay đổi này không bỏ xác thực hay báo sẵn sàng trước khi UI hoàn tất; cũng không giảm nhịp ESP để trì hoãn dựng nút.

## Phát hiện và sửa thêm

| Nhóm | Thay đổi |
|---|---|
| Context | Thêm nguồn `InGameController:Get():GetGPCharacter()` khi các nguồn nhân vật chính chưa hợp lệ. Ngoại hình ở sảnh có preview context riêng, không dùng nó để bật logic chiến đấu. |
| Dữ liệu | Nhận enum giáp `BreastPlate`, balo `Bag`; thêm fallback mesh. Sửa đường dẫn `DFM.StandaloneLua.BusinessTool.ItemHelperTool`, tên vật phẩm từ bảng và cache dữ liệu có thời hạn. |
| Bridge | Native trả boolean thành công kèm out-array không còn làm mất mảng kết quả. |
| Patch | Khôi phục chỉ sửa phạm vi được yêu cầu. Ghi native lỗi không làm mất giá trị gốc hoặc tạo bản ghi áp dụng giả. |
| Vũ khí | Giữ backup recoil/spread khi khôi phục lỗi; giữ reference cần thiết và thử lại. Bảo vệ thao tác ghi/rollback struct. |
| Nhân vật | Giữ vật liệu/scale gốc tới khi khôi phục thành công. Nhận khi game thay vật liệu để giữ bản gốc mới và áp dụng lại. |
| Skin | Giữ descriptor/hero gốc khi khôi phục thất bại. Không ghi ngoại hình cũ lên hero hoặc vũ khí khác khi game tái dùng object. Hỗ trợ descriptor fallback, preview sảnh, lựa chọn nhân vật chờ actor và hủy lựa chọn chưa áp dụng. Khôi phục hiện tại theo đúng mục súng/dao/nhân vật. |
| Camera | Chỉ xóa backup mode/FOV/mesh sau khi khôi phục được; nhánh tắt tiếp tục thử lại nếu còn bản ghi. |
| Trạng thái | Footer theo nhóm tính năng, log `ui_prepared`/`ui_all_ready` và nguồn trạng thái bắn/ADS. Lỗi native hoặc chưa có actor có trạng thái chờ/lỗi cụ thể. |

Giữ các sửa ở V16.4 về capsule box, nhịp vẽ/metadata riêng, vật phẩm/giá/GID, FPS ở sảnh, camera mode, descriptor dao và FashionID nhân vật. Những nhánh đó vẫn cần kiểm tra hiệu ứng thực tế trong game.

## Bảng API và phần chưa xác nhận

`API_AUDIT_V16_5.json` ghi 283 vị trí gọi literal, tương ứng 172 tên: 108 tên có dấu vết trong dump, 49 tên trong bản tham chiếu cũ, 15 tên cần đối chiếu native runtime. Có 13 vị trí gọi bằng tên động chưa được công cụ phân giải tự động.

Tên xuất hiện trong dump chỉ là bằng chứng về tên, không chứng minh đầy đủ đối số, chữ ký C++ hoặc kết quả trên phiên bản game đang dùng. Dump là Lua dựng lại từ Slua và không chứa toàn bộ định nghĩa native. Vì vậy chưa thể gọi đây là “đầy đủ toàn bộ API”.

15 tên chưa có bằng chứng trong hai nguồn trên: `Conv_NameToString`, `GetBulletSpeed`, `GetCurrentWeapon`, `GetFocalLocation`, `GetGPCameraMode`, `GetWeaponManager`, `GetWeaponMesh`, `IsADS`, `IsAiming`, `IsFiring`, `LineOfSightTo`, `ProjectWorldLocationToScreen`, `SetClipping`, `SetControlRotation`, `SetOwnerNoSee`. Một số là API UE thông dụng hoặc nhánh dự phòng; không tìm thấy trong dump không đồng nghĩa chắc chắn không tồn tại. Source vẫn kiểm tra khả dụng và xử lý lỗi.

## Kiểm tra

- Toàn project: 61/61 test qua, gồm biên dịch Lua 5.3 bằng WASM, adapter cấp phép, input và các module engine.
- Fixture UI: kiểm tra cả 7 tab đã chuẩn bị; mở/đóng nhiều lần, lần đầu vào từng tab, đổi mục/phân trang skin không tăng số widget.
- Kiểm tra lỗi: ảnh gán thất bại dùng fallback; setter chữ lỗi không báo ready; khôi phục native thất bại giữ backup và lần thử lại thành công; tránh khôi phục nhầm object đổi chủ/hero/vũ khí.
- Có kiểm tra kéo/cuộn, bố cục theo viewport/DPI, đường vẽ/vòng FOV, hạn mức widget và metadata bằng fixture. Không suy ra số FPS trên điện thoại từ những kiểm tra này.

Kết quả phát hành/luồng tải có chữ ký nằm trong `BUILD_REPORT.json`. Chưa test trực tiếp trên điện thoại. Các file mô phỏng UI là ảnh từ cây widget trong fixture, không phải ảnh chụp game.

Khi kiểm tra bản trên máy: đăng nhập lại để lấy menu đang chọn trên server. Bộ nạp V17/CHANNEL_V15 không thay đổi. Log cần đối chiếu là `DFM/NVHMOD_ENGINE_STATUS.txt`; không gửi key hoặc token.
