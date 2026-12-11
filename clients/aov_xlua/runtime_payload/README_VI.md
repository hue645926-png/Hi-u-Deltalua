# Runtime LQFull/Menu34 của chủ — sửa merge v15

Đầu vào: `Resources/LQFullMenu34.bytes`, Git blob
`25e926ae3452e8469aa2ab3bad70f000688a7088` trong
`hieunguyen1842006-creator/bola-clone-ipa`. Hash và binding ở `manifest.json`.
V15 sửa lời gọi UI ở return chung, truyền instance, tách virtual counter và
cho phép first paint không cần chạm. `repair_menu.py` áp dụng các sửa này trong
luồng import, trước bước kiểm tra metadata. Không thêm offset native.

Đây là runtime của chủ bổ sung cho bộ nạp `.5013`, chưa chứng minh là response
menu server gốc. Hai tab cuối còn placeholder, nền dùng màu phẳng thay chrome.

`source/HeroSkin_1` và `source/HeroSkin_2` là đầu vào build IFix có nhãn.
`reference/Menu34Full.cs` là C# của chủ để đọc/đối chiếu, không phải source
C# gốc toàn project hoặc đầu vào compiler hiện tại.

Đã đối chiếu 1.030 extern và toàn bộ hook/field với native+metadata build
`1.64.1.1810130`. Module nhập đổi font sang `LegacyRuntime.ttf` và bỏ hook
`IsAtMyTeam`; 74 block còn đủ source, 47 hook được nạp sau xác thực.

Nhập lại từ đầu, khi có hai binary game đúng hash trong manifest:

```sh
python3 -m pip install -r runtime_payload/tools/requirements.txt
python3 runtime_payload/import_payload.py --pack /path/to/LQFullMenu34.bytes \
  --native-dir /path/to/ipa-inspection
```

Thư mục native cần `UnityFramework.macho` và `global-metadata.dat`. Resolver
trong `tools/native_metadata.py` là phân tích tĩnh với địa chỉ RVA đo ở build
đích. Nhập lại ghi đè source module, nên lưu sửa trước.

Để sửa instruction/string mà giữ nguyên binding:

```sh
python3 runtime_payload/accept_source_edits.py
python3 auth/build_login_patch.py
python3 -m unittest discover -s auth/tests -p 'test_*.py' -q
python3 build.py --output /path/to/AOV-edited.5013
```

Binding thay đổi bị từ chối để yêu cầu đối chiếu metadata lại. Sau thay core,
đăng ký release/hash mới theo README trước khi dùng key thật trên thiết bị.

`bundle.py` tạo container KRX1 v3 cho VM18 gốc từ source; context cố định chỉ
là định dạng dữ liệu, không phải license. Quyền mount lấy từ phiên NVHMOD có
chữ ký và nonce một lần. Rollback gỡ hai assembly rồi nạp lại patch gốc.
Kiểm tra UI/native hiện dùng mock/interpreter; cần xác minh trên iPad.
