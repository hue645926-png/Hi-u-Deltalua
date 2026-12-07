#!/usr/bin/env python3
"""Create a private owner package with their existing key, without activating it."""
from pathlib import Path
import argparse,json,zipfile,re,hashlib
p=argparse.ArgumentParser(description=__doc__);p.add_argument('--runtime-dir',required=True,type=Path);p.add_argument('--key-json',required=True,type=Path);p.add_argument('--out',required=True,type=Path);a=p.parse_args()
source=a.runtime_dir/'Saved/LuaDebug/LuaSource/DFM/BusinessEntrance'
key=json.loads(a.key_json.read_text())['key'].strip().upper();assert re.fullmatch(r'[A-Z0-9-]{10,96}',key)
assert {f.name for f in source.iterdir()}=={'0','30','31','EntranceFlow.lua'}
a.out.parent.mkdir(parents=True,exist_ok=True)
instructions='''NVHMOD — BẢN RIÊNG CỦA BẠN, CÓ KEY ĐÃ CẤP

Bản này tự nạp và xác thực key khi mở game. Hạn dùng bắt đầu sau khi máy chủ chấp nhận lần đăng nhập đầu tiên.
1. Tắt hẳn game.
2. Mở thư mục DFM trong ZIP. Chép toàn bộ nội dung của nó vào thư mục DFM đang dùng trên điện thoại, gồm BusinessEntrance VÀ hai file TXT nằm bên ngoài BusinessEntrance.
Đường dẫn DFM:
/storage/emulated/0/Android/data/com.garena.game.dfvn/files/UE4Game/DeltaForce/DeltaForce/Saved/LuaDebug/LuaSource/DFM/
Chép đè/ghép nội dung, không xóa các file game khác hoặc file định danh cài đặt.
3. Mở lại game. Cửa sổ sẽ tự gửi key lên máy chủ khi sẵn sàng. Không cần dán hay bấm nút.
4. Nếu key không hợp lệ hoặc mất mạng, màn hình sẽ giữ thông báo lỗi và không thử liên tục. Có thể dùng ABC để nhập lại key.

NVHMOD_LICENSE_KEY.txt chứa key riêng; không chia sẻ ZIP này cho người khác.
NVHMOD_AUTO_LOGIN.txt chứa số 1 để bật tự đăng nhập. Xóa file AUTO_LOGIN nếu muốn đăng nhập bằng nút.
Không đổi thời hạn, giới hạn thiết bị hoặc cơ chế xác thực của máy chủ. Công cụ đóng gói không kích hoạt key.
Chưa kiểm thử trực tiếp trên điện thoại của bạn.
'''
with zipfile.ZipFile(a.out,'w',zipfile.ZIP_DEFLATED)as z:
 for f in sorted(source.iterdir()):z.write(f,'DFM/BusinessEntrance/'+f.name)
 z.writestr('DFM/NVHMOD_LICENSE_KEY.txt',key+'\n')
 z.writestr('DFM/NVHMOD_AUTO_LOGIN.txt','1\n')
 z.writestr('HUONG_DAN.txt',instructions)
with zipfile.ZipFile(a.out)as z:
 assert z.testzip()is None
 assert z.read('DFM/NVHMOD_LICENSE_KEY.txt').decode().strip()==key
 for f in source.iterdir():assert z.read('DFM/BusinessEntrance/'+f.name)==f.read_bytes()
a.out.chmod(0o600)
print(json.dumps({'archive':str(a.out),'private_owner_key_included':True,'auto_login_opt_in_file':True,'key_activated_by_packaging':False,'bytes':a.out.stat().st_size,'sha256':hashlib.sha256(a.out.read_bytes()).hexdigest()}))
