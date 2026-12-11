# Đối chiếu bản gốc với v15 sau lần thử iPad

Đã mở bằng codec có xác thực cả inputs/original.5013, LIEN-QUAN-original-from-readable-v7.5013 và gói v15. So sánh toàn bộ đối tượng plist sau giải mã cho thấy bản dựng v7 bằng gốc, gồm cả dữ liệu, đường dẫn và digest. V15 giữ nguyên năm rule, thay rule HeroSkin_4 để đổi luồng login và nạp runtime. Sự bằng nhau của dữ liệu trong file không bao hàm response động của server cũ.

| Thao tác | Gốc | V15 | Mức kiểm chứng |
|---|---|---|---|
| Vào màn hình key | VM36 dựng giao diện | Dùng lại constructor, thay phần xử lý submit và thông báo | Có ảnh giao diện trên iPad |
| Xác thực | VM7 gửi request, VM18 xử lý response, có vùng metadata, Lua và hai patch | SDK NVHMOD xác thực, dùng container cục bộ có hai patch Menu34, vùng metadata và Lua rỗng | Hai luồng khác nhau theo source |
| Mở menu | Hành vi phụ thuộc nội dung response trong phiên | Chờ game gọi get_frameSynchr, rồi VM22 gọi VM24 | iPad timeout không tìm được canvas, ui=0 |
| Chạm tab và đóng | Chưa có dữ liệu tương tác từ menu remote | Test IFix chạm giữa tab 1, giữa nút đóng đạt. Chạm sát mép trái bên trong nút đóng thất bại | Mô hình Unity, kích thước mặc định |
| Khi UI không xuất hiện | Chưa có trace gốc cùng tình huống | Sau 15 giây gỡ runtime, xóa phiên phía client rồi refresh bảng key | Khớp trạng thái màn hình người dùng báo |

V15 ghi bộ đếm sau khi VM24 đã truy cập và cập nhật field UI. Giá trị mặc định 0 không định vị được lỗi giữa dispatch, đầu VM24 và ghi PlayerPrefs. Trong VM18, hai kết quả PatchManager.Load bị Pop. Trong test, render_frame chủ động gọi run(22,...). Test đó chỉ chứng minh hành vi khi getter đã được gọi.

Phép thử chạm được lưu tại auth/tests/test_menu_touch_audit.py. Vùng ngang hiển thị của nút đóng ở scale 1 là 366–422, điều kiện nhận chạm trong IFix là 388 < x < 448. Tăng thời gian chờ không xử lý sai lệch này. Hai tab placeholder và thiếu sprite chrome vẫn là khác biệt đã biết của nguồn Bola.

Để định vị lỗi thiết bị, cần dấu vết cùng thời điểm xác thực: giá trị và giờ sửa Documents/nvh_step.txt, nếu có, cùng lỗi Unity/IFix trong khoảng 15 giây. File cũ hoặc thiếu file không đủ để kết luận getter chưa chạy. Để xác nhận tương đương menu gốc cần cả response gốc hợp lệ hoặc quan sát đối chứng trên cùng build. Chưa có số phần trăm tương đương hành vi đáng tin.
