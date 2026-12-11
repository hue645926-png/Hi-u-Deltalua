#!/usr/bin/env python3
"""Build six original resources from the labeled source project and export .5013."""
import argparse
import copy
import getpass
import hashlib
import io
import json
from pathlib import Path
import re
import struct
import subprocess
import sys
import tempfile
import time
import zipfile
import zstandard
from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes

ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'tools'))
from ifix_source import assemble_module,jsonable
from verify_swift_logic import mixed_key,lqmb_parse
from codec5013 import decode,encode

def sha(raw):return hashlib.sha256(raw).hexdigest()
def load(path):return json.loads(path.read_text())
def write_json(path,value):path.parent.mkdir(parents=True,exist_ok=True);path.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n')

def read_hex(path):
 out=bytearray()
 for no,line in enumerate(path.read_text().splitlines(),1):
  text=line.split('#',1)[0].strip()
  if not text:continue
  m=re.fullmatch(r'([0-9a-fA-F]{8}):\s*([0-9a-fA-F ]+)',text)
  if not m or int(m[1],16)!=len(out):raise ValueError(f'{path}:{no}: offset hoặc hex không hợp lệ')
  out.extend(bytes.fromhex(m[2]))
 return bytes(out)

def protect(plain,name,tag=0x67):
 assert tag==0x67
 count=16-len(plain)%16
 op=Cipher(algorithms.AES(mixed_key(name)),modes.CBC(bytes(16))).encryptor()
 return struct.pack('<HHI',0x4a22,tag,len(plain))+op.update(plain+bytes([count])*count)+op.finalize()

def dependencies(config):
 assert zstandard.__version__==config['dependencies']['zstandard'],'ZSTANDARD_VERSION'
 assert sha((ROOT/'tools/unluac.jar').read_bytes())==config['dependencies']['unluac_jar_sha256'],'UNLUAC_CHANGED'
 assert sha((ROOT/'config/aov-zstd.dict').read_bytes())==config['dictionary_sha256'],'DICTIONARY_CHANGED'
 p=subprocess.run(['java','-version'],capture_output=True,text=True,timeout=10)
 assert p.returncode==0 and re.search(r'version "21\.',p.stderr+p.stdout),'JAVA_21_REQUIRED'

def build_resources(dest=None,allow_edits=False):
 began=time.monotonic();cfg=load(ROOT/'config/project.json');dependencies(cfg)
 for path,digest in cfg['reading_only_hashes'].items():
  if sha((ROOT/path).read_bytes())!=digest:
   raise ValueError('Đã sửa file góc nhìn chưa có compiler tương đương: '+path+'. Hãy sửa file source mà bảng kê chỉ tới; không bỏ qua chỉnh sửa.')
 result={};reports=[];source_digest=hashlib.sha256()
 for path in sorted((ROOT/'source').rglob('*')):
  if path.is_file():source_digest.update(path.relative_to(ROOT).as_posix().encode()+b'\0'+path.read_bytes()+b'\0')
 for name in ('HeroSkin_1','HeroSkin_2','HeroSkin_3','HeroSkin_4'):
  ir,plain=assemble_module(ROOT/'source/IFix'/name);wire=protect(plain,name);result[name+'.bytes']=wire
  # Parse the actual rebuilt resource body, not only the original JSON.
  assert lqmb_parse(plain)==ir
  reports.append({'name':name+'.bytes','source_kind':'labeled IFix source','methods':len(ir['blocks']),'bytes':len(wire),'sha256':sha(wire),'original_sha256':cfg['resource_sha256'][name+'.bytes']})
  if dest:write_json(dest/'IFix'/name/'patch.json',jsonable(ir))
 dictionary=zstandard.ZstdCompressionDict((ROOT/'config/aov-zstd.dict').read_bytes());decoder=zstandard.ZstdDecompressor(dict_data=dictionary)
 for name in ('KernelLua.pkg.bytes','TS.pkg.bytes'):
  folder=ROOT/'source/Packages'/name;manifest=load(folder/'package.json');buf=io.BytesIO();detail=[]
  with tempfile.TemporaryDirectory(prefix='lq-study-lua-')as temp,zipfile.ZipFile(buf,'w')as archive:
   for number,entry in enumerate(manifest['entries']):
    source=folder/entry['source'];kind=entry['kind']
    if kind=='lua':
     normalized=Path(temp)/str(number)
     proc=subprocess.run(['java','-jar',str(ROOT/'tools/unluac.jar'),'--opmap',str(ROOT/'tools/lua53-opmap.txt'),'--assemble','--output',str(normalized),str(source)],capture_output=True,timeout=30)
     if proc.returncode:raise ValueError('LUA_ASSEMBLE_FAILED:'+entry['name']+':'+proc.stderr.decode(errors='replace')[-1000:])
     chunk=normalized.read_bytes();assert chunk[:6]==b'\x1bLuaS\x00'and chunk[13]==4,'NORMALIZED_LUA_HEADER'
     original_chunk=chunk[:5]+b'\x01'+chunk[6:13]+chunk[14:]
     plain=read_hex(folder/entry['prefix'])+original_chunk
    elif kind=='quickjs':plain=bytes.fromhex(entry['header_hex'])+read_hex(source)
    elif kind=='tdr_binary':plain=read_hex(source)
    elif kind=='text_source':plain=source.read_bytes()
    else:raise ValueError('UNSUPPORTED_ENTRY_KIND:'+kind)
    if not allow_edits:assert sha(plain)==entry['decoded_sha256'],'DECODED_SOURCE_DRIFT:'+entry['name']
    if entry['tag']==0x67:wire=protect(plain,Path(entry['name']).stem)
    elif entry['tag']==0xef00:
     frame=read_hex(folder/entry['frame'])
     # Compressed frames are cached format data. They cannot replace changed source silently.
     if decoder.decompress(frame,max_output_size=32*1024*1024)!=plain:
      if not allow_edits:raise ValueError('ZSTD_SOURCE_MISMATCH:'+entry['name'])
      frame=zstandard.ZstdCompressor(dict_data=dictionary,level=3).compress(plain)
     wire=struct.pack('<HHI',0x4a22,0xef00,len(plain))+frame
    else:raise ValueError('UNMEASURED_RESD_TAG')
    if not allow_edits:assert sha(wire)==entry['wrapped_sha256'],'WRAPPER_DRIFT:'+entry['name']
    zi=entry['zip'];info=zipfile.ZipInfo(entry['name'],tuple(zi['date_time']))
    for k,v in zi.items():
     if k not in ('date_time','extra_hex','comment_hex'):setattr(info,k,v)
    info.extra=bytes.fromhex(zi['extra_hex']);info.comment=bytes.fromhex(zi['comment_hex']);archive.writestr(info,wire)
    detail.append({'entry':entry['name'],'kind':kind,'decoded_sha256':sha(plain),'wrapped_sha256':sha(wire)})
  raw=buf.getvalue();result[name]=raw
  with zipfile.ZipFile(io.BytesIO(raw))as check:assert check.testzip()is None and len(check.infolist())==len(manifest['entries'])
  reports.append({'name':name,'source_kind':'assembled Lua / full QuickJS bytecode / text / TDR','entries':len(detail),'bytes':len(raw),'sha256':sha(raw),'original_sha256':cfg['resource_sha256'][name],'entry_checks':detail})
 for r in reports:
  r['matches_original']=r['sha256']==r['original_sha256']
  if not allow_edits:assert r['matches_original'],'RESOURCE_DRIFT:'+r['name']
 if dest:
  for name,data in result.items():(dest/name).write_bytes(data)
 report={'format':'study-build-report-v7','resources':reports,'all_six_resources_match_original':all(r['matches_original']for r in reports),
  'source_tree_sha256':source_digest.hexdigest(),'elapsed_seconds':round(time.monotonic()-began,3),
  'compiled_ifix_methods':95,'assembled_lua_chunks':26,'quickjs_high_level_recompiled':False,
  'game_runtime_verified':False,'original_behavior_restored_by_byte_identity':not allow_edits}
 return result,report

def main():
 p=argparse.ArgumentParser(description=__doc__)
 p.add_argument('--out-dir',type=Path,default=ROOT/'build');p.add_argument('--input',type=Path);p.add_argument('--package-out',type=Path);p.add_argument('--allow-edits',action='store_true');a=p.parse_args()
 a.out_dir.mkdir(parents=True,exist_ok=True)
 resources,report=build_resources(a.out_dir,a.allow_edits)
 if a.package_out:
  assert a.input,'ORIGINAL_5013_REQUIRED';assert not a.package_out.exists(),'OUTPUT_ALREADY_EXISTS'
  cfg=load(ROOT/'config/project.json');original=a.input.read_bytes();assert sha(original)==cfg['original_package_sha256'],'WRONG_ORIGINAL_BUILD'
  password=getpass.getpass('Package password: ');payload,original_check=decode(original,password)
  rebuilt=copy.deepcopy(payload)
  for rule in rebuilt['project']['rules']:
   name=rule['replacementFilename'];assert name in resources
   rule['replacementData']=resources[name];rebuilt['replacementDigests'][rule['id']]=hashlib.sha256(resources[name]).digest()
  output=encode(rebuilt,password);verified,check=decode(output,password);password=None
  assert verified==rebuilt
  report['output_package']=check;report['all_reconstructed_payload_values_equal_original']=rebuilt==payload
  assert a.allow_edits or rebuilt==payload,'PAYLOAD_DRIFT'
  a.package_out.parent.mkdir(parents=True,exist_ok=True);a.package_out.write_bytes(output)
 write_json(a.out_dir/'build-report.json',report)
 print(json.dumps({'resources':len(resources),'six_resources_match_original':report['all_six_resources_match_original'],'source_tree_sha256':report['source_tree_sha256'],'seconds':report['elapsed_seconds'],'package':str(a.package_out)if a.package_out else None}))

if __name__=='__main__':main()
