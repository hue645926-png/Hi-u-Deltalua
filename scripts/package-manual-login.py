#!/usr/bin/env python3
"""Package a manual-login client, explicitly disabling the previous personal auto-login flag."""
from pathlib import Path
import argparse,zipfile,hashlib,json
p=argparse.ArgumentParser(description=__doc__);p.add_argument('--runtime-dir',required=True,type=Path);p.add_argument('--out',required=True,type=Path);a=p.parse_args()
config=json.loads((a.runtime_dir.parent/'PUBLIC_CONFIG.json').read_text());assert config.get('login_mode')=='manual','Build with --manual-login before packaging'
source=a.runtime_dir/'Saved/LuaDebug/LuaSource/DFM/BusinessEntrance'
single=bool(config.get('inline_bootstrap'))
assert {f.name for f in source.iterdir()}==({'EntranceFlow.lua'}if single else{'0','30','31','EntranceFlow.lua'})
a.out.parent.mkdir(parents=True,exist_ok=True)
with zipfile.ZipFile(a.out,'w',zipfile.ZIP_DEFLATED)as z:
 for f in sorted(source.iterdir()):z.write(f,'DFM/BusinessEntrance/'+f.name)
 if not single:z.writestr('DFM/NVHMOD_AUTO_LOGIN.txt','0\n')
 protection=''
 if config.get('payload_delivery')=='ram_v1':
  protection='''
MENU CHỈ TẢI VÀ CHẠY TRONG RAM
Gói này không chứa lõi menu, kể cả dưới dạng mã hóa. File 31 chỉ là dấu nhận diện nhỏ để ghi đè file 31 mã hóa của bản cũ. Không xóa toàn bộ DFM.
Sau khi xác thực key, Worker kiểm tra phiên, thiết bị, hạn dùng và trạng thái key rồi mới gửi bytecode menu qua HTTPS POST. Base64url chỉ là cách truyền dữ liệu nhị phân an toàn qua API của game, không phải lớp mã hóa menu.
Bộ nạp đối chiếu SHA-256 với giá trị trong token đã xác thực chữ ký trước khi chạy menu bằng load trong RAM. Không ghi menu vào file hay cache ổ đĩa; request và response đều có no-store. Cần mạng mỗi lần mở phiên game mới.
Khi thoát hẳn tiến trình game, bộ nhớ được hệ điều hành thu hồi. Dữ liệu cài đặt, lựa chọn menu và key/định danh vẫn có thể được lưu như trước. Không ngăn được người có key hợp lệ trích mã trong lúc chạy.
Bản phát hành: '''+config.get('release_id','Kênh '+config.get('channel_id','stable'))+'\n'
  if single:protection=protection.replace('File 31 chỉ là dấu nhận diện nhỏ để ghi đè file 31 mã hóa của bản cũ.','Bộ nạp 0 được nhúng trong EntranceFlow.lua; không cần file 0 bên ngoài. 30/31 không còn được dùng. Sau khi thay EntranceFlow.lua, có thể xóa riêng các file 0, 30, 31 cũ trong BusinessEntrance.')
 elif config.get('payload_layout')=='bundle_v1':
  protection='''
BẢN MÃ HÓA LÕI + BỘ NẠP
File 31 chứa cả lõi menu và adapter, mã hóa AES-256-CTR kèm HMAC-SHA256 và đối chiếu SHA-256 đã ký. Chỉ mở sau khi đăng nhập key hợp lệ; không ghi bản giải mã ra file.
0, 30 và EntranceFlow được đóng gói để các chuỗi bên trong không hiện trực tiếp khi mở bằng trình soạn thảo. Lớp đóng gói này tự mở trên máy người dùng, không phải khóa bí mật giữ trên máy chủ; người phân tích vẫn có thể khôi phục khi chạy. File 30 chỉ là dấu nhận diện. Lõi 31 tiếp tục dùng khóa do máy chủ cấp sau xác thực.
Chép đủ cả bốn file cùng bản; không trộn 0/30/31/EntranceFlow từ ZIP khác. Bản phát hành: '''+config.get('release_id','Kênh '+config.get('channel_id','stable'))+'''
Key hiện có vẫn do cùng máy chủ kiểm tra; việc cập nhật này không tạo lại key và không đặt lại hạn dùng.
'''
 title='LOGIN_PROGRESS_V17 / CHANNEL_V15 / ROUND_SAFE_V8'if config.get('channel_id')else 'LOGIN_PROGRESS_V17 / DEVICE_V14 / ROUND_SAFE_V8'if config.get('device_identity')else('LOGIN_PROGRESS_V17 / SINGLE_FILE_V13 / ROUND_SAFE_V8'if single else('LOGIN_PROGRESS_V17 / RAM_MENU_V12 / ROUND_SAFE_V8'if config.get('payload_delivery')=='ram_v1'else 'LOGIN_PROGRESS_V17 / CRYPTO_FAST_V11 / ROUND_SAFE_V8'))
 guide='NVHMOD — '+title+''' 

1. Buộc dừng game trong Cài đặt Android để đóng phiên Lua cũ.
2. Mở DFM trong ZIP; chép toàn bộ nội dung vào DFM đang dùng, gồm BusinessEntrance và NVHMOD_AUTO_LOGIN.txt.
Đường dẫn:
/storage/emulated/0/Android/data/com.garena.game.dfvn/files/UE4Game/DeltaForce/DeltaForce/Saved/LuaDebug/LuaSource/DFM/
Không xóa file định danh cài đặt, key đã lưu hoặc các file game khác.
3. Sao chép đúng phần key dạng văn bản, rồi mở lại game.
4. Chạm ô key hoặc ABC để mở bàn phím NVHMOD trong menu. Nhập key, chọn XONG rồi ĐĂNG NHẬP. Bản này không dùng bàn phím Android.
Có thể sao chép key rồi bấm thẳng DÁN KEY hoặc DÁN VÀ ĐĂNG NHẬP mà không cần chạm ô key.
Ô key luôn bắt đầu trống, bỏ qua key đã lưu và cờ tự đăng nhập cũ. Clipboard chỉ được đọc sau khi bấm DÁN KEY hoặc DÁN VÀ ĐĂNG NHẬP.

MÀN HÌNH TẢI MỚI
Hiện “Phiên bản menu” đúng tên bản server đã chọn sau khi xác thực key. Trước xác thực, dòng này hiện dấu —.
Trong lúc chờ chỉ hiện “Đang tải… X%” và thanh tiến trình tương ứng; không ghi thao tác đọc/ghi RAM hay giải mã.
Phần trăm tính theo các bước đã hoàn tất và lượng dữ liệu đã xử lý. Khi game chưa cung cấp số byte tải dở, thanh giữ nguyên đến khi nhận đủ phản hồi; không chạy phần trăm giả theo thời gian. Menu chưa sẵn sàng thì chưa báo 100%.
100% hiển thị ngắn trước khi khung đăng nhập đóng và menu tiếp quản. Nếu khởi tạo lỗi, quay lại đăng nhập thay vì báo hoàn tất.

Giữ nguyên thao tác dán key và kết nối của bản đã chạy ổn.
Tiến trình tải/kiểm tra chạy qua các lát Timer để tiếp tục nhận thao tác. Cần thử trên điện thoại để đo thời gian mở thực tế.
ZIP này không chứa key riêng; dùng tiếp key đã cấp. Cửa sổ mới có tiêu đề NVHMOD // V1, khung bo góc và nhỏ hơn. Chế độ manual được biên dịch trong module 0, không bật auto chỉ bằng file TXT.
Nếu vẫn chờ lâu: gửi NVHMOD_LICENSE_STATUS.txt, nhất là boot_build, ui_build, ui_entry_mode, input_last_target, phase, crypto_scheduler, crypto_timer_ticks, crypto_phase, payload_percent, payload_elapsed_ms và core_stage. Nếu văng, thêm crypto_max_ms / boot_error. Không gửi key hoặc token.
Đã kiểm tra mô phỏng theo chữ ký SDK; chưa thử trực tiếp bản đóng gói mới trên điện thoại của bạn.
'''+protection
 if single:guide=guide.replace('chép toàn bộ nội dung vào DFM đang dùng, gồm BusinessEntrance và NVHMOD_AUTO_LOGIN.txt.','chép đè duy nhất BusinessEntrance/EntranceFlow.lua vào đúng thư mục tương ứng. Không cần chép thêm 0, 30 hoặc 31; chế độ manual nằm ngay trong bộ nạp nhúng.')
 if config.get('device_identity'):guide+='\nNHẬN DIỆN THIẾT BỊ\nSau khi bấm đăng nhập, bộ nạp đọc ID do game cung cấp (nếu có), băm SHA-256 rồi gửi cùng model, hệ điều hành và phiên bản client. Không gửi ID native dạng gốc. Không lấy hoặc giả lập số seri/IMEI. Web quản trị hiển thị ở Chi tiết key → Thiết bị đã liên kết → Xem ID thiết bị.\nID máy từ API game không phải chứng thực phần cứng. Nếu API không có ID, web ghi chỉ ID cài đặt. Nếu đã liên kết ID máy mà bản client sau đó không cung cấp được cùng ID, server từ chối; chủ key có thể đặt lại thiết bị để liên kết lại. Không tự reset key hoặc đổi ngày hết hạn.\n'
 if config.get('channel_id'):guide+='\nPHIÊN BẢN MENU TỪ SERVER\nBộ nạp tin cậy khóa ký và ABI cố định, nhận release/hash/kích thước đã ký sau đăng nhập. Web → Lua menu → tải file .lua, chờ biên dịch rồi chọn Sử dụng. Bản chọn áp dụng ở lần đăng nhập mới; phiên đang chạy giữ bản cũ đến khi thoát/đăng nhập lại. Đổi menu trên server không cần thay EntranceFlow.lua; lần này chỉ thay Entry để cập nhật giao diện đăng nhập.\n'
 z.writestr('HUONG_DAN.txt',guide)
with zipfile.ZipFile(a.out)as z:
 assert z.testzip()is None
 if single:assert set(z.namelist())=={'DFM/BusinessEntrance/EntranceFlow.lua','HUONG_DAN.txt'}
 else:assert z.read('DFM/NVHMOD_AUTO_LOGIN.txt').strip()==b'0'
print(json.dumps({'archive':str(a.out),'private_key_included':False,'manual_login':True,'bytes':a.out.stat().st_size,'sha256':hashlib.sha256(a.out.read_bytes()).hexdigest()}))
