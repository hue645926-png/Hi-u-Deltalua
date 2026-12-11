# Giao thức và bộ nạp khôi phục từ .5013 gốc

`original_runtime.py` là bản đọc được của request/response gốc, đo từ các
method VM7/8/10/15/18/19/20/21 và literal giải qua VM3 trong HS4. Build/hash,
literal, khóa công khai và kích thước header ở `measured-build.json`.

Response có magic `KRX1`, version 1/2/3, IV 16 byte, cipher length i32LE tại
offset 21, ciphertext từ 25 và HMAC-SHA256 32 byte cuối. AES-CBC/PKCS7 và
HMAC dùng khóa dẫn xuất theo context phiên; xác thực MAC trước khi giải mã.
Payload chia metadata/Lua/IFix first/IFix second. Thứ tự gốc: metadata → marker
→ Lua/gate/clear → IFix second → IFix first. Giữ nguyên thứ tự này khi dựng v14.

`inspect_response.py` chỉ xuất dữ liệu từ capture hợp lệ, không thực thi payload.
`audit_original.py` xác thực file gốc và đối chiếu cả sáu tài nguyên với build.
Các test so sánh Python với VM gốc được interpreter diễn giải; API BCL/Unity
được mô hình hóa, không phải chạy game thật.

```sh
python3 -m unittest discover -s recovery/tests -p 'test_*.py' -q
python3 recovery/audit_original.py --report /path/to/original-coverage.json
python3 recovery/inspect_response.py --help
```

Audit hỏi mật khẩu gói. Không gửi key thật tới endpoint cũ. Host gốc không
phân giải DNS trong lần kiểm tra ở `evidence/endpoint-reachability.json`.
Chưa thu được remote menu gốc; runtime v14 có nguồn riêng được ghi rõ trong
`../runtime_payload/manifest.json`.
