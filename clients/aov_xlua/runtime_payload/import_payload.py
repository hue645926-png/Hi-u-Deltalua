#!/usr/bin/env python3
"""Import the owner's LQFullMenu34, resolve it against the named game, emit source."""
import argparse,collections,hashlib,importlib.util,json,struct,sys,tempfile
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'baseline/tools'))
from verify_swift_logic import resd_decrypt,lqmb_parse
from ifix_source import dump_module,assemble_module,NAMES,jsonable
from vm_decode import records
spec=importlib.util.spec_from_file_location('measured_metadata',Path(__file__).parent/'tools/native_metadata.py')
meta=importlib.util.module_from_spec(spec);sys.modules[spec.name]=meta;spec.loader.exec_module(meta)

class Native:
 def __init__(self,path):
  self.data=path.read_bytes();assert hashlib.sha256(self.data).hexdigest()==meta.CONFIG['native_sha256']
  assert struct.unpack_from('<I',self.data)[0]==0xfeedfacf
  self.segments=[];position=32
  for _ in range(struct.unpack_from('<I',self.data,16)[0]):
   cmd,size=struct.unpack_from('<II',self.data,position)
   if cmd==0x19:
    va,_,off,count=struct.unpack_from('<QQQQ',self.data,position+24);self.segments.append((va,off,count))
   position+=size
 def offset(self,rva,length=1):
  for va,off,count in self.segments:
   if va<=rva and rva+length<=va+count:return off+rva-va
  raise ValueError('UNMAPPED_RVA')
 def unpack(self,fmt,rva):return struct.unpack_from(fmt,self.data,self.offset(rva,struct.calcsize(fmt)))

def resolve(m,patch,method):
 value=m.resolve_method(patch,method)
 if value['resolved']:return value
 # This build contains Mono.Math.BigInteger in two assemblies. Respect the
 # assembly qualifier already recorded by IFix instead of choosing a slot.
 owner=patch['types'][method['declType']];assembly=meta.split_top(owner)[1]
 matches=[]
 for candidate in value.get('candidates',[]):
  row=m.methods[candidate['metadata_method_index']]
  images=[image for image in m.images if image[2]<=row[1]<image[2]+image[3]]
  if len(images)==1 and m.string(images[0][0]).removesuffix('.dll')==assembly:matches.append(candidate)
 if len(matches)!=1:return value
 chosen=matches[0]['metadata_method_index'];row=m.methods[chosen]
 return {'resolved':True,'metadata_method_index':chosen,'token':hex(row[5]),'owner':meta.clr_name(owner),'declaring_assembly':assembly,
  'name':method['name'],'return_type':m.type_name(row[2]),'parameters':value['parameters'],
  'parameter_names':[m.string(m.parameters[row[3]+i][0])for i in range(row[9])],
  'is_static':bool(row[6]&0x10),'flags':hex(row[6]),'generic_arguments':[],
  'signature':m.type_name(row[2])+' '+meta.clr_name(owner)+'::'+method['name']+'('+', '.join(value['parameters'])+')'}

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--pack',type=Path,required=True);p.add_argument('--native-dir',type=Path,required=True);a=p.parse_args()
 folder=Path(__file__).parent;data=a.pack.read_bytes();assert data[:4]==b'LQ2\0'
 with tempfile.TemporaryDirectory()as temporary:
  staged=Path(temporary);(staged/'ipa-inspection').mkdir()
  (staged/'ipa-inspection/global-metadata.dat').symlink_to((a.native_dir/'global-metadata.dat').resolve())
  meta.ROOT=staged;m=meta.Metadata(Native(a.native_dir/'UnityFramework.macho'))
  position=8;modules=[]
  for _ in range(struct.unpack_from('<I',data,4)[0]):
   count=data[position];position+=1;name=data[position:position+count].decode();position+=count
   size=struct.unpack_from('<I',data,position)[0];position+=4;wire=data[position:position+size];position+=size
   _,_,plain,_=resd_decrypt(wire,Path(name).stem);patch=lqmb_parse(plain)
   removed=[]
   if name=='HeroSkin_2.bytes':
    removed=[h for h in patch['interpret']if h['method']['name']=='IsAtMyTeam']
    patch['interpret']=[h for h in patch['interpret']if h['method']['name']!='IsAtMyTeam']
    # resources.assets identifies Unity 2022.3.5f1; retain a valid built-in font.
    patch['strings']=['LegacyRuntime.ttf'if s=='Arial.ttf'else s for s in patch['strings']]
    from repair_menu import repair
    repairs=repair(patch,NAMES)
   signatures={'methods':[resolve(m,patch,v)for v in patch['methods']],
    'hooks':[{**resolve(m,patch,h['method']),'vm':h['vm']}for h in patch['interpret']],
    'fields':[{'resolved':True,'is_new':True,'name':f['name']}if f['isNew']else m.resolve_field(patch,f)for f in patch['fields']]}
   assert all(v['resolved']for group in signatures.values()for v in group),'UNRESOLVED_NATIVE_BINDING'
   destination=folder/'source'/Path(name).stem;dump_module(patch,signatures,destination)
   compiled=assemble_module(destination)[1]
   bindings={k:v for k,v in patch.items()if k not in ('blocks','strings','nextAlloc')}
   modules.append({'name':name,'bridge':patch['bridge'],'input_sha256':hashlib.sha256(wire).hexdigest(),'plain_sha256':hashlib.sha256(compiled).hexdigest(),'bindings_sha256':hashlib.sha256(json.dumps(jsonable(bindings),sort_keys=True,separators=(',',':')).encode()).hexdigest(),'methods':len(patch['blocks']),'hooks':len(patch['interpret']),'resolved_externs':len(signatures['methods']),'removed_hooks':[h['method']['name']for h in removed],'repairs':repairs if name=='HeroSkin_2.bytes'else []})
  assert position==len(data)
  report={'format':'aov-owner-runtime-v14','game_build':'1.64.1.1810130','native_sha256':meta.CONFIG['native_sha256'],'metadata_sha256':meta.CONFIG['metadata_sha256'],
   'origin':'https://github.com/hieunguyen1842006-creator/bola-clone-ipa/blob/main/Resources/LQFullMenu34.bytes','origin_blob_sha':'25e926ae3452e8469aa2ab3bad70f000688a7088','pack_sha256':hashlib.sha256(data).hexdigest(),'modules':modules,
   'unity_version':'2022.3.5f1','is_original_5013_remote_payload':False,'original_remote_payload_recovered':False,'ui_reference':'reference/Menu34Full.cs','ui_limitations':['Two tabs are placeholders in the owner Menu34 source.'],'ios_game_tested':False}
  (folder/'manifest.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n')
  print(json.dumps({'modules':modules,'all_native_bindings_resolved':True}))

if __name__=='__main__':main()
