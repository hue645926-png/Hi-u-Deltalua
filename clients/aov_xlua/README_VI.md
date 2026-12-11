# AOV XLua client v13 — backend module riêng

**Lỗi đã xác nhận:** v13 xác thực key thành công rồi chỉ đóng GUI key và
hiện thông báo; chưa nạp menu tính năng AOV. Câu `Đã mở NVHMOD` không chứng
minh có menu. Cần source/payload Lua/IFix server gốc để nối phần còn thiếu.
Chưa có bản sửa menu; xem báo cáo `known-menu-issue.json`.

Target: com.garena.game.kgvn, iOS arm64, build 1.64.1.1810130.
ABI: `aov-xlua-5013-v1`. Cần server module `src/aov_xlua.mjs` trong repo NVHMOD.

V13 giữ bảng login gốc, tách client AOV khỏi DFM. API `/api/aov/v1/auth/*` dùng GET/header JSON cho WebRequest gốc; key và token không đặt trong URL. SDK chỉ chấp nhận claim ký game=aov, đúng ABI/release/hash/nonce/device/time. ID cài đặt riêng AOV1_… và Unity native hash khi lấy được ID hợp lệ.

Không còn đọc input `_G` qua DoString hoặc LuaFunction.Call/userdata. Native request, async và stream nằm trong một virtual static Object[] slot IFix. Slot/constructor/opcode được đối chiếu native trong auth/native-runtime-evidence.json; các extern mới được ghi ở native-http-proof/resolution. Output chỉ là Lua chuỗi được escape bằng helper gốc; không trả object C# sang Lua. PlayerPrefs chỉ giữ trace/loại exception, không lưu key/token/body.

Chỉ HeroSkin_4.bytes thay đổi. Năm tài nguyên còn lại trùng gốc. VM36 dựng GUI giữ nguyên. Client AOV không dùng channel/menu runtime của DFM.

## Build

Python3.12 + Java21; dependencies pin trong requirements.txt; Lua5.3.6 source và unluac1.2.3.569 kèm theo.

```sh
python3 -m pip install -r requirements.txt
make -C vendor/lua-5.3.6/src generic
python3 -m unittest discover -s auth/tests -p 'test_*.py' -v
python3 -m unittest discover -s baseline/tests -p 'test_*.py' -v
python3 -m unittest discover -s baseline/tools -p 'test_codec5013.py' -v
python3 build.py --output /path/to/AOV-v13.5013
```

Build hỏi mật khẩu gói. Sửa auth core phải regenerate bằng `python3 auth/build_login_patch.py` rồi kiểm tra/đăng ký release mới.

Tích hợp module server cục bộ:

```sh
python3 auth/local_integration.py --server-root /path/to/Hi-u-Deltalua
```

Script dùng Worker/D1 thật ở loopback và key test riêng. Native IFix được interpreter diễn giải, API C# mô phỏng; output Lua chạy bằng interpreter Lua5.3. Không gọi đây là test Unity/iPad.

Sau khi server mới đã deploy, chạy `auth/smoke_aov.py --owner-backup /path/to/private-backup.zip --lua /path/to/lua53`. Script kiểm tra config/ABI/public key trước khi đăng ký release, khóa key test và logout admin sau kiểm tra. Không có backup/private signing key/OAuth token trong client source.

## Giới hạn

Server đã deploy module AOV, version `c1ba4206-e4b8-48f1-91f5-dd41dd8b2333`; release v13 đã đăng ký. Smoke production đã qua login/chữ ký, đổi key, refresh và revoke; DFM stable V20.10 giữ nguyên. Xem verification.json, deployment.json và auth/production-smoke-report.json. Người dùng báo đã thấy thông báo kích hoạt trên thiết bị nhưng không có menu sau OK. V13 hiện chỉ xác minh luồng auth; chưa có luồng nạp menu và chưa có bản sửa menu.

Preflight trước deploy: Python urllib mặc định nhận Cloudflare 403/1010; User-Agent ứng dụng `NVHMOD-AOV-XLua/1.0` nhận JSON 404 của Worker khi chưa có module. Sau deploy, cùng công cụ đi hết AOV API trên HTTPS. Metadata game không có `HttpWebRequest.set_UserAgent`, nên không thêm extern thiếu; kết nối edge từ WebRequest native phải xác minh trên thiết bị.

Code source thật ở source/IFix và auth/*.lua/*.py. baseline/reading/CSharp chỉ là góc nhìn để đọc, không phải source C# gốc compilable. Phần Lua tính năng server cũ từng tải về không có trong đầu vào, chưa khôi phục.

Đóng hẳn game trước khi nhập gói. Mật khẩu gói giữ nguyên. Mã mới có prefix NVH-AOV-*; nếu lỗi cần lưu nguyên dòng mã/loại exception. Không gửi key/token trong log.
