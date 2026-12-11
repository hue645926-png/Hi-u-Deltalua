"""Repair the measured Menu34 merge's unreachable instance call and field alias."""
import copy
BRANCHES={'Br','Brtrue','Brfalse','Beq','Bne_Un','Bge','Bgt','Ble','Blt','Bge_Un','Bgt_Un','Ble_Un','Blt_Un'}

def insert(block,at,added,names):
 """Branches to the insertion point enter the added code, not skip over it."""
 assert len(added)%2==0
 n=len(added)//2;result=[]
 def target(pc):return pc+(n if pc>at else 0)
 for pc in range(len(block['instrs'])//2):
  if pc==at:result.extend(added)
  op,arg=block['instrs'][2*pc:2*pc+2];name=names[op]
  if name in BRANCHES:arg=target(pc+arg)-(pc+(n if pc>=at else 0))
  elif name=='Leave':arg=target(arg)
  result.extend([op,arg])
 return {'instrs':result,'handlers':[[h[0],h[1]]+[target(v)for v in h[2:]]for h in block['handlers']]}

def repair(patch,names):
 ops={v:k for k,v in names.items()}
 def code(*pairs):return [v for name,arg in pairs for v in (ops[name],arg)]
 assert not any(f['name']=='__nvhUiCalls'for f in patch['fields']),'MENU_REPAIR_ALREADY_APPLIED'
 assert patch['fields'][45]['name']=='__mCalls'and patch['fields'][45]['isNew']
 counter=copy.deepcopy(patch['fields'][45]);counter['name']='__nvhUiCalls'
 ui_field=len(patch['fields']);patch['fields'].append(counter)
 hook=patch['blocks'][22]
 assert hook['instrs'][2020:2022]==code(('Call',24))
 assert hook['instrs'][2022:2026]==code(('Ldloc',16),('Ret',1))
 hook['instrs'][2020:2022]=code(('Nop',0))
 patch['blocks'][22]=insert(hook,1011,code(('Ldarg',0),('Call',(1<<16)|24),('Pop',0)),names)
 ui=patch['blocks'][24]
 for pc in range(len(ui['instrs'])//2):
  op,arg=ui['instrs'][pc*2:pc*2+2]
  if names[op]in {'Ldfld','Stfld'}and arg==45:ui['instrs'][pc*2+1]=ui_field
 def string(value):
  if value not in patch['strings']:patch['strings'].append(value)
  return patch['strings'].index(value)
 # In lobby-driven builds the signed client owns UI updates, including in battle.
 flag=string('NVHMOD.AOV.menu.lobbyPaint')
 patch['blocks'][22]=insert(patch['blocks'][22],1011,code(('Ldstr',flag),('Ldc_I4',0),('CallExtern',(2<<16)|45),('Brtrue',4)),names)
 # Match the rendered button centered at (394,230.5), size (56,50).
 import struct
 for old,new in [(388.,366.),(448.,422.),(203.,205.5),(258.,255.5)]:
  def bits(f):return struct.unpack('<i',struct.pack('<f',f))[0]
  matches=[pc for pc in range(len(ui['instrs'])//2) if ui['instrs'][pc*2:pc*2+2]==code(('Ldc_R4',bits(old)))]
  assert len(matches)==1,(old,matches)
  ui['instrs'][matches[0]*2+1]=bits(new)
 # Keep first paint independent of the idle/touch throttle.
 assert ui['instrs'][122:126]==code(('Brtrue',5),('Ldnull',0))
 ui=insert(ui,62,code(('Ldstr',95),('CallExtern',(1<<16)|36),('Ldnull',0),('CallExtern',(2<<16)|239),('Brtrue',5)),names)
 # Record entry and caught construction failures without disk writes or secrets.
 error_slot=string('NVHMOD.AOV.menu.ui.error');calls_slot=string('NVHMOD.AOV.menu.ui.calls')
 ui=insert(ui,8744+5,code(('Ldstr',error_slot),('Ldc_I4',1),('CallExtern',(2<<16)|229)),names)
 ui=insert(ui,32,code(('Ldstr',calls_slot),('Ldarg',0),('Ldfld',ui_field),('CallExtern',(2<<16)|229)),names)
 patch['blocks'][24]=ui
 return ['reachable_instance_menu_call_on_every_getter_return','separate_virtual_ui_counter','first_paint_without_touch','prefs_ui_entry_and_exception_diagnostics']
