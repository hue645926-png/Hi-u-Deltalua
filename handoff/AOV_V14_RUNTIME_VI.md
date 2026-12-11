> Cập nhật v15: người dùng đã báo v14 timeout `__nvhMenuCanvas`. Đã xác định
> call dựng UI không thể tới và thiếu instance; xem `handoff/AOV_V15_MENU_CALL_VI.md`.

# AOV v14: source tái tạo và gói .5013 thử thiết bị

Ngày 11/12/2026, nhánh `aov-xlua-login-v1`. Client ở `clients/aov_xlua`.
Đọc README client, `verification.json` và `runtime_payload/README_VI.md`.

V13 bị thiếu pipeline menu sau xác thực; v14 nối SDK có chữ ký tới VM18 gốc,
nạp hai module IFix LQFull/Menu34 của chủ, đợi đủ widget/font rồi đóng GUI key.
Nạp lỗi/timeout/thu hồi phiên sẽ gỡ module và khôi phục hai patch baseline.
Nonce mount dùng một lần; không đọc object/userdata từ DoString và không gửi
lệnh điều khiển menu ra chat mạng. Không có network/timer SDK lúc vào sảnh.

Nguồn gốc được tách rõ: cả sáu tài nguyên gốc dựng lại trùng byte; 95 method
IFix, 26 Lua, 169 QuickJS/2.878 function có dữ liệu đọc được. Giao thức gốc
được viết lại trong `recovery/original_runtime.py` và đối chiếu VM interpreter.
Chưa lấy lại remote menu cũ; host gốc không phân giải DNS khi thử, không gửi
credential. V14 bổ sung runtime từ repo Bola của chủ, blob
`25e926ae3452e8469aa2ab3bad70f000688a7088`, không khẳng định đó là menu remote
gốc 100%. Hai tab Menu34 còn placeholder, thiếu sprite chrome gốc. C# tham chiếu
để học; đầu vào build là IFix có nhãn, chưa có C#/JS cấp cao gốc toàn bộ.

Target `com.garena.game.kgvn`, arm64, `1.64.1.1810130`, Unity `2022.3.5f1`.
1.030 extern và toàn bộ hook/field runtime đã đối chiếu native metadata đúng
hash. Bỏ `IsAtMyTeam` tránh đưa lại lỗi banner; font dùng LegacyRuntime.ttf.
V14 chỉ thay HS4 và digest của nó trong plist. Mật khẩu gói `bannei.ai.vn`.

Release `aov-5013-auth-v7-fad5f972ab1b`, hash core
`fad5f972ab1b3dcbcfee6623056641fee24212d38d6d2882df6aa23b9fd35f6c`.
Artifact `LIEN-QUAN-NVHMOD-v14-runtime-rebuild.5013`, SHA256
`14389e73d5d3a7c252a68d766e41d78d854030df45dceda8531beee04e3b93e6`.
Đã đăng ký release qua API và qua smoke production AOV: ký/login/đổi key/
refresh/revoke; key thử đã khóa, admin logout. Không deploy Worker, không đổi
schema/secret hoặc chọn lại DFM stable. Module AOV dùng Worker version hiện có
`c1ba4206-e4b8-48f1-91f5-dd41dd8b2333`.

77 unit test đạt: auth/native/menu 32, recovery 13, baseline 18, codec 14.
Worker/D1 loopback thật và HTTPS production đã thử; native C#/Unity, frame
dựng menu còn mô phỏng. GCM/readback và Swift Foundation structure đều đạt.
V14 chưa chạy iPad; phải kiểm tra UI, tương tác, đổi cảnh, logout và tính năng
trong target thật trước khi gọi là hoàn chỉnh. Xem clean-build trong report.

Sửa auth trong `auth/`; sửa module runtime trong `runtime_payload/source/`,
chạy `accept_source_edits.py`, regenerate client, test/build và đăng ký hash
mới. Không sửa runtime DFM để xử lý lỗi AOV. Đầu ra là gói dữ liệu game `.5013`.
