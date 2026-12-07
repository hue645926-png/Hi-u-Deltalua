# Clipboard API đối chiếu với SDK

Bộ đọc ưu tiên các hàm được tìm thấy trong SDK, không dùng địa chỉ bộ nhớ hay offset:

| Lớp / hàm | Dạng dữ liệu SDK | Cách gọi Lua |
|---|---|---|
| `ULuaExtension.GetFromClipboard` | `/Script/DFMLuaSupport.LuaExtension.GetFromClipboard`, một `FString ReturnValue`, không có đầu vào | `ULuaExtension.GetFromClipboard()` |
| `ULuautils.ClipboardPaste` | `/Script/LAI.Luautils.ClipboardPaste`, một trường `FString str` dạng tham số | `ULuautils.ClipboardPaste("")`, đọc các giá trị trả về của binding out parameter |
| `UGPToolGUI.GetClipboardText` | `/Script/GPTools.GPToolGUI.GetClipboardText`, một `FString ReturnValue` | `UGPToolGUI.GetClipboardText()` |

`ULuaExtension` và `ULuautils` cũng có mặt trong các file Lua gốc người dùng cung cấp (các lời gọi `GetLuaDebugPath`, `GetWorldType`, `GetWorldNetMode`). Mỗi hàm vẫn được kiểm tra khả dụng ở runtime vì SDK tham chiếu là bản PC và các build mobile có thể khác.

Nguồn tham chiếu SDK: https://github.com/User7720842/DeltaForce-SDK (file `SDK.rar`).

- Git tree: `2d17cb20d967f31b58ae22a38fe81ffb04dbbc8b`
- SHA-256 archive: `358b7cccb20da9da8807140118668797675ee5100268e8941801a1fc5f5cf649`
- Các file đã đối chiếu: `DFMLuaSupport_parameters.hpp`, `LAI_parameters.hpp`, `GPTools_parameters.hpp`.

Source phát hành không chứa SDK archive hoặc dump bộ nhớ. Chỉ giữ mô tả chữ ký tối thiểu để giải thích lựa chọn API. Các hàm chỉ đọc clipboard; không gọi hàm sao chép/ghi đè clipboard. Kiểm tra source/bytecode dùng các chữ ký này và mô phỏng receiver/out parameter/FString; chưa kiểm thử API trực tiếp trên thiết bị người dùng.
