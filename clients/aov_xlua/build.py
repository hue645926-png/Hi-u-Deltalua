#!/usr/bin/env python3
"""Build the direct original-client patch on the verified v7 baseline."""
import argparse
import copy
import getpass
import hashlib
import importlib.util
import json
from pathlib import Path
import plistlib
import sys

ROOT=Path(__file__).resolve().parent
BASE=ROOT/'baseline'
sys.path.insert(0,str(BASE/'tools'))
sys.path.insert(0,str(ROOT/'auth'))
from ifix_source import assemble_module,restore
from codec5013 import decode,encode
from build_login_patch import core_manifest,bootstrap
spec=importlib.util.spec_from_file_location('original_source_builder',BASE/'build.py')
baseline=importlib.util.module_from_spec(spec);spec.loader.exec_module(baseline)

def sha(data):return hashlib.sha256(data).hexdigest()
def read(path):return json.loads(path.read_text())

def compile_resources(out):
 config=read(ROOT/'auth/client-config.json')
 _,current=core_manifest(config)
 assert current==config['payload_sha256'],'AUTH_SOURCE_CHANGED_REGENERATE_AND_REGISTER_RELEASE'
 assert config['endpoint']=='https://nvhmod-license-v1.nguyenhieu1842006.workers.dev'
 assert config['release_id']=='aov-5013-auth-v7-'+current[:12]
 assert (ROOT/'auth/build/bootstrap.lua').read_text()==bootstrap(config),'STALE_BOOTSTRAP'
 original,base_report=baseline.build_resources()
 resources=dict(original);modules=[]
 for name in ('HeroSkin_1','HeroSkin_2','HeroSkin_3','HeroSkin_4'):
  module,plain=assemble_module(ROOT/'source/IFix'/name)
  expected=restore(read(ROOT/'auth/build/IFix'/name/'patch.json'))
  assert module==expected,'SOURCE_SNAPSHOT_DIFFERS:'+name
  raw=baseline.protect(plain,name)
  resources[name+'.bytes']=raw
  if name=='HeroSkin_4':
   original_module=assemble_module(BASE/'source/IFix/HeroSkin_4')[0]
   assert module['blocks'][36]==original_module['blocks'][36],'ORIGINAL_NATIVE_GUI_CHANGED'
   assert module['strings'][122]==original_module['strings'][122],'ORIGINAL_GUI_PREFIX_CHANGED'
   assert len(module['blocks'])==51,'UNEXPECTED_NATIVE_RUNTIME_HELPERS'
   assert bootstrap(config)in module['strings'],'VM7_SDK_SOURCE_DIFFERS'
  modules.append({'name':name,'bytes':len(raw),'sha256':sha(raw),'same_as_v7':raw==original[name+'.bytes']})
 changed=[name for name in resources if resources[name]!=original[name]]
 assert changed==['HeroSkin_4.bytes'],changed
 out.mkdir(parents=True,exist_ok=True)
 for name,raw in resources.items():(out/name).write_bytes(raw)
 report={'format':'nvhmod-aov-v14-runtime-rebuild','endpoint':config['endpoint'],'release_id':config['release_id'],
  'auth_manifest_sha256':current,'baseline_source_tree_sha256':base_report['source_tree_sha256'],
  'baseline_six_resources_equal_original':base_report['all_six_resources_match_original'],
  'changed_resources':changed,'modules':modules,'lazy_auth_timer':True,'one_repeating_timer':True,
  'runtime_policy':config['runtime'],'gui_separate_from_sdk':True,'sdk_loaded_only_on_login':True,
  'original_native_gui_byte_exact':True,'startup_sdk_scripts':0,'native_auth_entry_point':7,'native_http_entry_point':46,'native_http_cleanup':47,'lua_networking_bindings_required':False,'http_deferred_until_timer':True,'native_local_defaults_explicit':True,'aov_server_module_required':True,'transport':'native-bcl-get-v1','xlua_userdata_transport':False,'diagnostic_prefs_fallback':True,
  'game_build':'1.64.1.1810130','iphone_runtime_verified':False}
 report.update(runtime_menu_required=True,native_menu_entry_point=48,native_menu_rollback=49,
  runtime_source='runtime_payload/source',runtime_provenance='owner Bola LQFull/Menu34; original 5013 loader',
  original_remote_menu_recovered=False,menu_widget_readiness_required=True,
  runtime_native_bindings_resolved=True,runtime_hook_count=47,removed_runtime_hooks=['IsAtMyTeam'],
  runtime_ui_limitations=['Two tabs are placeholders in the owner Menu34 source.'])
 return resources,report

def main():
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('--input',type=Path,default=ROOT/'inputs/original.5013')
 parser.add_argument('--output',type=Path)
 parser.add_argument('--out-dir',type=Path,default=ROOT/'build')
 args=parser.parse_args()
 resources,report=compile_resources(args.out_dir)
 if args.output:
  assert args.input,'ORIGINAL_5013_REQUIRED'
  assert not args.output.exists(),'OUTPUT_EXISTS'
  raw=args.input.read_bytes()
  assert sha(raw)==read(BASE/'config/project.json')['original_package_sha256'],'WRONG_GAME_PACKAGE'
  password=getpass.getpass('Package password: ')
  original,original_check=decode(raw,password)
  payload=copy.deepcopy(original)
  for rule in payload['project']['rules']:
   replacement=resources[rule['replacementFilename']]
   rule['replacementData']=replacement
   payload['replacementDigests'][rule['id']]=hashlib.sha256(replacement).digest()
  expected=copy.deepcopy(original)
  old_rule=next(rule for rule in expected['project']['rules']if rule['replacementFilename']=='HeroSkin_4.bytes')
  old_rule['replacementData']=resources['HeroSkin_4.bytes']
  expected['replacementDigests'][old_rule['id']]=hashlib.sha256(resources['HeroSkin_4.bytes']).digest()
  assert payload==expected,'UNEXPECTED_PAYLOAD_CHANGE'
  encoded=encode(payload,password)
  verified,checks=decode(encoded,password);password=None
  assert verified==payload
  args.output.parent.mkdir(parents=True,exist_ok=True);args.output.write_bytes(encoded)
  (args.out_dir/'authenticated-payload.plist').write_bytes(plistlib.dumps(verified,fmt=plistlib.FMT_BINARY,sort_keys=False))
  report['input_package_sha256']=original_check['package_sha256']
  report['output_package']=checks
  report['only_hs4_data_and_digest_changed']=True
 (args.out_dir/'build-report.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n')
 print(json.dumps({'endpoint':report['endpoint'],'release_id':report['release_id'],'changed_resources':report['changed_resources'],
  'output':str(args.output)if args.output else None,'package_sha256':report.get('output_package',{}).get('package_sha256')}))

if __name__=='__main__':main()
