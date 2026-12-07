#!/usr/bin/env python3
"""Rebuild login UI for an already registered release, preserving encrypted core 31."""
from pathlib import Path
import argparse,subprocess,sys,shutil,json,zipfile,hashlib,os
root=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser(description=__doc__);p.add_argument('--release-dir',required=True,type=Path);p.add_argument('--out',required=True,type=Path);p.add_argument('--manual-login',action='store_true');p.add_argument('--luac',default=os.environ.get('LUAC','luac5.3'));a=p.parse_args()
base=a.release_dir.resolve();out=a.out.resolve();out.mkdir(parents=True,exist_ok=True)
config=json.loads((base/'PUBLIC_CONFIG.json').read_text());assert config.get('ready')is True
if a.manual_login:config['login_mode']='manual'
config_path=out/'PUBLIC_CONFIG.json';config_path.write_text(json.dumps(config,indent=2)+'\n')
original=base/'TEST/Saved/LuaDebug/LuaSource/DFM/BusinessEntrance';core=(original/'31').read_bytes()
run=out/'TEST';shutil.copytree(base/'TEST',run,dirs_exist_ok=True)
runtime=run/'Saved/LuaDebug/LuaSource/DFM/BusinessEntrance'
r=subprocess.run([sys.executable,str(root/'scripts/build-native.py'),'--config',str(config_path),'--out',str(runtime),'--luac',a.luac],capture_output=True,text=True,check=True)
report=json.loads(r.stdout);assert (runtime/'31').read_bytes()==core
(runtime.parent/'bootstrap.source.lua').unlink(missing_ok=True)
assert {f.name for f in runtime.iterdir()}=={'0','30','31','EntranceFlow.lua'}
(run/'HUONG_DAN.txt').write_text('''NVHMOD V1 — SỬA CỬA SỔ ĐĂNG NHẬP

Dùng tiếp key và web quản trị đã cấp. Lõi mã hóa 31 và bản phát hành giữ nguyên.
1. Tắt hẳn game.
2. Sao lưu BusinessEntrance hiện tại.
3. Chép đè đủ 4 file 0, 30, 31, EntranceFlow.lua vào:
/storage/emulated/0/Android/data/com.garena.game.dfvn/files/UE4Game/DeltaForce/DeltaForce/Saved/LuaDebug/LuaSource/DFM/BusinessEntrance/
Không xóa toàn bộ DFM, file định danh cài đặt hoặc các file game khác.
4. Sao chép key trước khi mở lại game.
5. Cửa sổ nhận chạm qua DFMGameHudDelegates và đọc ngón tay bằng GetInputTouchState mỗi khung hình.
Có Dán key, Dán và đăng nhập, Đăng nhập; dùng ABC để nhập key bằng bàn phím ngay trong menu nếu bàn phím điện thoại không mở.
Chế độ manual: ô key luôn trống khi mở, bỏ qua key đã lưu và cờ auto cũ; chỉ đọc clipboard khi bấm Dán key hoặc Dán và đăng nhập.
Chế độ thường: key hợp lệ có sẵn trong clipboard sẽ tự điền khi cửa sổ mở nếu API clipboard được game cung cấp.
Nếu báo không có API clipboard: chạm ô key và dùng Dán của bàn phím điện thoại.

Nếu vẫn lỗi, gửi DFM/NVHMOD_LICENSE_STATUS.txt; không gửi key hoặc token.
Chưa kiểm thử trực tiếp trên điện thoại; đã kiểm tra với native mock và lõi V1 thực.
''',encoding='utf8')
archive=out/'NVHMOD_V1_LOGIN_FIX_TEST.zip'
with zipfile.ZipFile(archive,'w',zipfile.ZIP_DEFLATED)as z:
 for f in sorted(run.rglob('*')):
  if f.is_file():z.write(f,f.relative_to(run))
with zipfile.ZipFile(archive)as z:assert z.testzip()is None
report.update(release_id=config['release_id'],endpoint=config['endpoint'],encrypted_core_unchanged=True,phone_tested=False,login_host='viewport',manual_login=config.get('login_mode')=='manual',files={f.name:{'bytes':f.stat().st_size,'sha256':hashlib.sha256(f.read_bytes()).hexdigest()}for f in sorted(runtime.iterdir())})
(out/'LOGIN_FIX_BUILD_REPORT.json').write_text(json.dumps(report,indent=2)+'\n')
# PUBLIC_CONFIG.json above is the exact public configuration compiled into module 0.
print(json.dumps({'archive':str(archive),'encrypted_core_unchanged':True,'release_id':config['release_id'],'bytes':archive.stat().st_size}))
