# Backup đầy đủ của chủ dự án

Chủ dự án đã yêu cầu trực tiếp: “Up cả lên vì là của t không cần giấu làm gì”. Theo yêu cầu đó, NVHMOD_OWNER_PRIVATE_HANDOFF.zip được lưu cùng source trong repo Private hue645926-png/Hi-u-Deltalua.

Archive không đặt thêm mật khẩu, gồm:

- .state/production/secrets.json và OWNER_ACCESS.txt: thông tin quản trị, private signing JWK, pepper/master key.
- .state/production/phone-key.json: key chủ; không dùng cho smoke test.
- Cấu hình Worker/D1 và public config.
- .state/releases/*.json: vật liệu các release legacy.
- backup/production-d1.sql: snapshot D1 lúc bàn giao, gồm dữ liệu key/thiết bị/phiên/menu/source/artifacts/audit.

Khôi phục trên máy mới, từ root clone:

```sh
unzip owner-backup/NVHMOD_OWNER_PRIVATE_HANDOFF.zip -d .
node handoff/prepare-production-local.mjs
```

Sau đó dùng web quản trị để upload/chọn menu hoặc đăng nhập lại Cloudflare OAuth để sửa backend. Đọc handoff/RESUME_VI.md và SERVER_AND_RELEASE_VI.md. Không import SQL vào D1 production còn hoạt động; snapshot này dành cho phục hồi có chủ đích. Không đổi pepper/signing identity khi chỉ cần tiếp tục phát triển.

Archive không chứa phiên OAuth Cloudflare, token GitHub hay token của nền tảng chat. Các phiên công cụ đó đăng nhập lại trên máy mới. Thông tin truy cập dự án đã có trong archive, không cần đưa giá trị ra log hoặc chat.
