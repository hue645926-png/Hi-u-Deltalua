# AOV v15 — sửa call dựng menu không thể tới

Nhánh `aov-xlua-login-v1`, source `clients/aov_xlua/`, ngày 11/12/2026.
Người dùng thử v14: key được xác thực nhưng `NVH-MENU-UI-TIMEOUT: __nvhMenuCanvas`.
Ảnh không có bằng chứng rằng game đã gọi frame hook hoặc UI constructor.

## Lỗi đã đo trong source v14

VM22 `get_frameSynchr`: pc1009 nhảy thẳng pc1011/return, bỏ qua pc1010 gọi
VM24. Call bị bỏ qua còn ghi argc=0, trong khi VM24 dùng arg0 làm instance.
Ngoài ra hai block dùng chung field mới `__mCalls` do merge trùng tên.
Testdriver v14 tự tạo sẵn widget sau mount nên không phát hiện lỗi này.

V15 đưa call về return chung, nạp instance và argc=1, bỏ giá trị null của helper,
giữ nguyên frame synchronizer trả về. Field UI mới `__nvhUiCalls` tách config.
First paint bỏ qua nhịp idle khi chưa có canvas. Không thêm offset hoặc thay
native binding hiện có; virtual field mới được kiểm tra trong import.
`runtime_payload/repair_menu.py` tái áp dụng được từ pack gốc của chủ.

Native catch UI ghi `NVHMOD.AOV.menu.ui.error`; bộ đếm UI ở
`NVHMOD.AOV.menu.ui.calls`. Lua trả `NVH-MENU-UI-EXCEPTION` nếu catch đã chạy,
hoặc timeout có `[ui=N]`. `ui=0` là chưa quan sát được UI entry, không chứng minh
load thành công là hook đã chạy. Bảng key refresh lại badge khi kết thúc lần thử.

## Kiểm chứng và giới hạn

80 test: auth/native/UI 35, recovery 13, baseline 18, codec 14. Model mới chạy
cả getter và toàn bộ thân UI từ module IFix đã load; frame không chạm đầu tiên
tạo 78 GameObject và đủ widget/font bắt buộc. 40 getter call giữ đúng giá trị
trả về, counter UI/config tách biệt; exception constructor được báo. Tích hợp
Worker/D1 dùng cùng interpreter UI thay các widget tạo sẵn của test v14.
C#/Unity API và việc game tự gọi getter vẫn là mô hình, không phải iPad test.

Target vẫn `com.garena.game.kgvn`, build `1.64.1.1810130`, iOS arm64,
Unity `2022.3.5f1`. Chỉ HS4/digest thay trong gói, năm tài nguyên gốc giữ byte.
V15 chưa chạy iPad. Menu nguồn LQFull/Menu34 của chủ, chưa thu được remote
menu gốc; hai tab còn placeholder và nền thiếu sprite chrome. Không coi đây
là tái tạo source C#/JS gốc 100%.

Release: `aov-5013-auth-v7-cd8f83b37167`.
Artifact: `LIEN-QUAN-NVHMOD-v15-menu-call-fix.5013`, mật khẩu `bannei.ai.vn`.
Báo cáo hiện tại: `clients/aov_xlua/verification.json`, `deployment.json`,
`auth/menu-call-regression.json`, `auth/production-smoke-report.json`.
Không cần deploy Worker để đăng ký client release này; không đổi DFM.
