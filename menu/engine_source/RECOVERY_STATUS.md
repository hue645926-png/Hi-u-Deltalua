# Trạng thái V16.5

Đã triển khai các nhóm runtime bằng 25 module Lua cấp cao: engine/context/entities/projection/catalog, cấu hình/lifecycle/tài nguyên, ESP, ngắm/projectile, vũ khí, vật liệu/scale, vật phẩm, skin, FPS/camera và menu nổi/UserWidget viewport.

Đây là bản viết lại, không phải file gốc tác giả với tên biến/comment đã phục hồi. Không dùng bản dịch thanh ghi hoặc bản giải biên dịch thử nghiệm còn lỗi làm engine mới. Source không nạp core cũ, không có VM/blob chương trình. Các chuỗi nhị phân build.py đưa vào file ghép là PNG.

Đã kiểm tra module trực tiếp, file ghép qua WASM compiler, fixture game, adapter cấp phép và bộ nạp một file qua HTTP/token có chữ ký. Chưa xác nhận tương thích trên điện thoại. README_VI.md ghi rõ các API phụ thuộc phiên bản game.

V16.5 bổ sung kiểu màu SlateColor, đo giới hạn chữ, kéo nội dung/thanh cuộn, tọa độ viewport đầy đủ và hạn mức việc theo từng tick. Xem README_VI.md và BUILD_REPORT.json về kiểm tra/phiên bản server. Xuất source riêng không tự đổi phiên bản; thao tác chọn bản trên web mới đổi kênh. Các phiên bản cũ vẫn giữ để quay lại.

Bổ sung theo dump game xem DUMP_INTEGRATION_V16_4.md. Scheduler/adapter, vật phẩm, camera/FPS, dao/nhân vật và GPASC/spread có regression theo đường gọi game. Chưa test điện thoại.

V16.5: cả 7 tab và tài nguyên được chuẩn bị trước ready; mở/chuyển tab không dựng lại nút. Các lỗi backup/khôi phục và API alias nêu ở SOURCE_AUDIT_V16_5.md.
