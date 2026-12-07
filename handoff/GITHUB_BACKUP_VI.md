# Trạng thái lưu Git khi bàn giao

Workspace ban đầu chưa có repository Git. Đã tạo nhánh main và commit snapshot source + hồ sơ bàn giao. Chưa thể tạo remote qua kết nối hiện tại: `gh repo create hue645926-png/nvhmod-handoff --private` trả `Resource not accessible by integration (createRepository)`. Trình duyệt Cloud không khởi động được để tạo bằng giao diện. Đây là thiếu quyền kết nối, không phải đã upload thành công.

Cần một repo Private trống do chủ tạo trên https://github.com/new hoặc URL repo Private được cấp quyền. Sau khi có URL, thêm remote/push bằng quyền chủ. Nếu connector báo 403 khi push, cấp repo cho kết nối GitHub và xác nhận quyền ghi rồi mới thử lại.

Bản tải NVHMOD_GITHUB_HANDOFF.zip chứa toàn cây source đã commit và NVHMOD_GIT_HANDOFF.bundle để chuyển cả commit sang máy khác. Không có bí mật production trong hai bản này. Backup truy cập/D1 là file NVHMOD_OWNER_PRIVATE_HANDOFF.zip riêng, tuyệt đối không commit.

Nếu dùng Git bundle:

```sh
git clone NVHMOD_GIT_HANDOFF.bundle nvhmod-handoff
cd nvhmod-handoff
git remote remove origin
git remote add origin https://github.com/TAI_KHOAN/REPO_PRIVATE.git
git push -u origin main
```

Nếu tải ZIP source thông thường, có thể git init/add/commit rồi push, nhưng lịch sử commit cũ chỉ được giữ khi dùng bundle. Trong cả hai trường hợp, đọc START_HERE trước khi sửa/deploy server.

Kiểm tra chuyển máy: đã xuất riêng cây file được Git quản lý sang thư mục tạm, chỉ dùng dependency đã cài và chạy lại đủ 61/61 test; không cần private .state của workspace gốc. Log handoff/logs/test-handoff-portability.log.
