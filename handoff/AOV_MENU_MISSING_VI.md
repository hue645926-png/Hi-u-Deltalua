> Cập nhật v15: người dùng đã báo v14 timeout `__nvhMenuCanvas`. Đã xác định
> call dựng UI không thể tới và thiếu instance; xem `handoff/AOV_V15_MENU_CALL_VI.md`.

> Lịch sử lỗi v13. V14 đã bổ sung luồng nạp/gỡ runtime và kiểm tra widget/font,
> dùng bộ nạp gốc + LQFull/Menu34 của chủ. Chưa thử iPad và chưa lấy lại payload
> remote gốc. Xem `README_VI.md` ở client và `handoff/AOV_V14_RUNTIME_VI.md` ở repo.

# V13: xác thực thành công nhưng không có menu

Người dùng báo ngày 11/12/2026: hiện thông báo `KÍCH HOẠT NVHMOD THÀNH CÔNG`,
bấm OK rồi không thấy menu. Ảnh cho thấy thông báo trước khi bấm OK;
việc không có menu sau OK là kết quả người dùng báo, chưa được agent chạy lại
trực tiếp trên iPad.

## Nguyên nhân đã xác nhận trong source

- `clients/aov_xlua/auth/vendor/auth_client.lua`, dòng 86: SDK chuyển sang
  trạng thái active và đặt câu `Key hợp lệ. Đã mở ...` ngay sau khi xác thực
  token. Callback `deps.authorized()` là tùy chọn.
- `auth/runtime.lua` truyền transport/status/device/crypto vào SDK nhưng
  không truyền callback nạp menu. `platform.license()` chỉ cập nhật marker
  và PlayerPrefs; nó không dựng menu tính năng.
- `auth/direct_client.lua`, dòng 14–26: hoàn tất GUI theo `isAuthorized()`.
  GUI đóng bảng key rồi mở message box. Nút OK của message box không được
  nối tới bộ nạp menu trong source v13.
- Gốc: `baseline/source/IFix/HeroSkin_4/methods/M00007_LicenseExchange.ifx`
  gọi M00018 sau HTTP; M00018 giải mã response, có nhánh chạy Lua bằng
  `LuaEnv.DoString` và nạp hai vùng IFix bằng `PatchManager.Load`.
  VM7 v13 được thay bằng SDK NVHMOD và không gọi đường nạp response này.
- `src/aov_xlua.mjs` hiện cung cấp config và install/challenge/login/refresh.
  Module này chưa lưu hoặc phân phối nội dung menu AOV.

Đây là thiếu luồng nạp/chạy menu, không có bằng chứng lỗi nằm ở nút OK.
Thông báo `Đã mở NVHMOD` đang diễn đạt quá phạm vi thực tế của v13.
Không được dùng kết quả auth smoke để khẳng định menu đã chạy.

## Đầu vào đã rà

Source v13 và baseline sáu tài nguyên `.5013`, các bản giải trước, asset
KernelLua/RemoteSync, thư mục Resources của Bola và danh sách asset trong
`5013-3.2.21-unsigned.ipa` đã được đối chiếu. Chưa tìm thấy bản sao Lua/IFix
do endpoint server cũ trả sau đăng nhập. IPA ứng dụng có 20 entry, không có
asset rời mang đuôi `.lua`, `.5013`, `.bytes`, `.ifx` hoặc `.lq`; điều này
không chứng minh mọi dữ liệu nhúng trong executable đều đã được loại trừ.

## Trạng thái và phần cần để tiếp tục

Giữ Worker AOV và DFM V20.10 như đã triển khai; không có lý do đổi login
hoặc signing key để chữa thiếu menu. Không phát gói chỉ đổi câu báo lỗi và
gọi đó là bản sửa menu.

Cần source menu Liên Quân hoặc bản sao payload Lua/IFix mà server gốc trả
về cho phiên đăng nhập hợp lệ. Có dữ liệu này mới đối chiếu hợp đồng đầu vào,
chuyển phần phân phối sang AOV, nối callback sau xác thực và kiểm tra sự tồn
tại/tương tác/vòng đời của menu, rồi mới đóng gói candidate mới.

Chưa dựng menu thay thế, chưa sửa artifact v13 và chưa tuyên bố lỗi đã hết.
