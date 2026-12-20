#!/usr/bin/env python3
"""Ghép source Lua thành một file upload; không mã hóa, không biên dịch bytecode ở máy chủ này."""
from pathlib import Path
import argparse,hashlib,json
root=Path(__file__).resolve().parent
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--out',type=Path,default=root/'dist/NVHMOD_MENU_SOURCE.lua')
args=parser.parse_args()
modules=sorted((root/'nvhmod').rglob('*.lua'))
header='''-- NVHMOD V1: source engine viết lại, có module và tên biến theo vai trò.
-- Đầu vào của server compiler V15. Không có bytecode/VM hoặc core cũ nhúng.
-- Sửa từng module trong project rồi chạy build.py để ghép lại file này.
return function(environment)
    local loaders, cache, loading = {}, {}, {}
'''
parts=[header];manifest=[]
for path in modules:
 name=path.relative_to(root).with_suffix('').as_posix().replace('/','.')
 source=path.read_text(encoding="utf-8")
 parts.extend(['\n-- ===== MODULE: '+name+' =====\n',
  'loaders['+json.dumps(name)+']=function(require)\nlocal _ENV=environment\n',source,'\nend\n'])
 manifest.append({'module':name,'path':path.relative_to(root).as_posix(),'sha256':hashlib.sha256(source.encode()).hexdigest()})
parts.append('''
    local function requireModule(name)
        if cache[name] ~= nil then return cache[name] end
        assert(not loading[name], "Phụ thuộc vòng: " .. name)
        local loader = assert(loaders[name], "Thiếu module: " .. name)
        loading[name] = true
        local result = loader(requireModule)
        loading[name] = nil
        cache[name] = result
        return result
    end
    local assets = {}
''')
glass=root/'assets/glass'
glass_names=json.loads((glass/'manifest.json').read_text(encoding="utf-8"))
assert len(glass_names)==len(set(glass_names)) and all(n.startswith('glass_') and n.replace('_','').isalnum() for n in glass_names)
runtime_art=[root/'assets/logo.png']
runtime_art.extend(glass/(n+'.png') for n in glass_names)
# Giữ lại ảnh minh họa loot và thumbnail skin gọn nhẹ cho tab Vật phẩm & Mod Skin Kiểu B.
gold=root/'assets/gold'
for keep in ('gold_loot','gold_thumb_kim','gold_thumb_xich','gold_thumb_bang','gold_thumb_bach'):
 p=gold/(keep+'.png')
 if p.exists(): runtime_art.append(p)
for path in runtime_art:
 data=path.read_bytes();assert data.startswith(b'\x89PNG\r\n\x1a\n')
 parts.append('-- PNG asset: '+path.name+' (ảnh, không phải mã chương trình)\n')
 parts.append('assets['+json.dumps(path.stem)+']="'+''.join('\\%03d'%b for b in data)+'"\n')
parts.append('''
    return function()
        local App = requireModule("nvhmod.app")
        local app = App.new(environment, assets)
        return app:start()
    end
end
''')
output=''.join(parts);args.out.parent.mkdir(parents=True,exist_ok=True)
temporary=args.out.with_suffix(args.out.suffix+'.tmp');temporary.write_bytes(output.encode("utf-8"));temporary.replace(args.out)
report={'source_file':args.out.name,'source_sha256':hashlib.sha256(output.encode()).hexdigest(),
 'source_bytes':len(output.encode()),'assets':{p.stem:len(p.read_bytes()) for p in runtime_art},'modules':manifest,'contains_old_core':False,'contains_vm':False,
 'recovered_original_symbols':False,'kind':'authored high-level rewrite, not identical original V11 code'}
args.out.with_suffix('.manifest.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'modules':len(modules),'source_bytes':len(output.encode()),'assets':len(runtime_art),'out':str(args.out)}))
