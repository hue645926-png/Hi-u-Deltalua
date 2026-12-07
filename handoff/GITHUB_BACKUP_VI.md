# Trạng thái lưu Git khi bàn giao

Đã đẩy snapshot source và hồ sơ bàn giao lên **https://github.com/hue645926-png/Hi-u-Deltalua**, nhánh **main**. Repo được xác nhận **Private**, tài khoản kết nối có quyền ADMIN. Commit snapshot đầu tiên: `989829541b9fae6feed5953478c78b1e07c8045d`.

Trước đó kết nối không có quyền tự tạo repo; chủ đã tạo repo trên và cung cấp URL. Push vào repo đó đã thành công, không còn chờ tạo repo. Các ghi chú cũ về lỗi createRepository chỉ là lịch sử, không phải blocker hiện tại.

Clone để tiếp tục:

```sh
git clone https://github.com/hue645926-png/Hi-u-Deltalua.git
cd Hi-u-Deltalua
```

Đọc START_HERE.md và handoff/NEXT_AGENT_PROMPT.md. Dùng tài khoản GitHub có quyền truy cập repo private; quyền GitHub không thay thế mật khẩu quản trị/Cloudflare OAuth.

Bản tải NVHMOD_GITHUB_HANDOFF.zip và NVHMOD_GIT_HANDOFF.bundle ban đầu trong chat là snapshot source-only, chưa có bí mật production. Sau đó chủ yêu cầu đưa cả backup lên: repo Private hiện có **owner-backup/NVHMOD_OWNER_PRIVATE_HANDOFF.zip**, gồm credential và D1; xem owner-backup/README.md. Clone nhánh main mới nhất để nhận cả phần bổ sung này.

Nếu dùng Git bundle:

```sh
git clone NVHMOD_GIT_HANDOFF.bundle nvhmod-handoff
cd nvhmod-handoff
git remote remove origin
git remote add origin https://github.com/hue645926-png/Hi-u-Deltalua.git
git push -u origin main
```

Nếu tải ZIP source thông thường, có thể git init/add/commit rồi push, nhưng lịch sử commit cũ chỉ được giữ khi dùng bundle. Trong cả hai trường hợp, đọc START_HERE trước khi sửa/deploy server.

Kiểm tra chuyển máy: đã xuất riêng cây file được Git quản lý sang thư mục tạm, chỉ dùng dependency đã cài và chạy lại đủ 61/61 test; không cần private .state của workspace gốc. Log handoff/logs/test-handoff-portability.log.
