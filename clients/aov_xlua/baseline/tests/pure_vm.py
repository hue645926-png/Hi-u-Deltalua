"""Bounded interpreter for pure-function experiments only; unknown externs fail closed."""
import sys
import math
import struct
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'))
from vm_decode import records
from ifix_source import NAMES

class ManagedError(Exception):
 def __init__(self,native_type='System.Exception'):
  super().__init__(native_type);self.native_type=native_type

class Ref:
 def __init__(self,values,index):self.values,self.index=values,index
 def get(self):return self.values[self.index]
 def set(self,value):self.values[self.index]=value

def utf16_units(value):
 raw=value.encode('utf-16-le',errors='surrogatepass')
 return[int.from_bytes(raw[i:i+2],'little')for i in range(0,len(raw),2)]

class PureVM:
 def __init__(self,patch,signatures):self.patch,self.signatures=patch,signatures;self.static_fields=[None]*len(patch.get('fsvm',[]))
 def initial_locals(self,count):return [None]*count
 def exception_matches(self,handler,exc):return True
 def cast(self,value,typeid):return value
 def type_value(self,typeid):return self.patch['types'][typeid]
 def field_get(self,value,index):raise NotImplementedError(('Ldfld',index))
 def field_set(self,value,index,new_value):raise NotImplementedError(('Stfld',index))
 def external(self,index,args):
  info=self.signatures[index];owner,name=info['owner'],info['name']
  if owner=='System.String':
   if name=='IsNullOrEmpty':return args[0]is None or args[0]==''
   if name=='get_Length':return len(utf16_units(args[0]))
   if name=='get_Chars':return utf16_units(args[0])[args[1]]
   if name=='ToUpperInvariant':return args[0].upper()
   if name=='ToLowerInvariant':return args[0].lower()
   if name=='Replace':return args[0].replace(args[1],args[2])
   if name=='Trim':
    from recovered_algorithms import DOTNET_WHITESPACE
    return args[0].strip(DOTNET_WHITESPACE)
   if name=='Substring':return args[0][args[1]:args[1]+args[2]]if len(args)==3 else args[0][args[1]:]
   if name=='IndexOf':return args[0].find(chr(args[1]),args[2])
   if name=='StartsWith':return args[0].lower().startswith(args[1].lower())if args[2]==5 else args[0].startswith(args[1])
   if name=='Equals':return args[0].lower()==args[1].lower()if args[2]==5 else args[0]==args[1]
  if owner=='System.Text.Encoding':
   if name=='get_UTF8':return 'utf8'
   if name=='GetString':return bytes(args[1]).decode('utf8',errors='replace')
   if name=='GetBytes':return list(args[1].encode('utf8'))
  if owner=='System.BitConverter'and name=='ToString':return '-'.join(f'{v:02X}'for v in args[0])
  if owner=='System.Buffer'and name=='BlockCopy':
   source,start,dest,offset,count=args;dest[offset:offset+count]=source[start:start+count];return None
  if owner in ('System.Security.Cryptography.RandomNumberGenerator','System.Security.Cryptography.RNGCryptoServiceProvider')and name=='GetBytes':
   args[0].fill(args[1]);return None
  if owner=='System.Array'and name=='Clear':
   for i in range(args[1],args[1]+args[2]):args[0][i]=0
   return None
  if owner=='System.Text.StringBuilder':
   if name=='.ctor':return []
   if name=='Append':
    value=args[1];args[0].extend([value]if isinstance(value,int)else utf16_units(value));return args[0]
   if name=='ToString':return b''.join(v.to_bytes(2,'little')for v in args[0]).decode('utf-16-le',errors='surrogatepass')
  if owner=='System.Object'and name=='ToString'and isinstance(args[0],list):
   return b''.join(v.to_bytes(2,'little')for v in args[0]).decode('utf-16-le',errors='surrogatepass')
  raise NotImplementedError(info.get('signature',str(info)))
 def run(self,bid,args,limit=1000000):
  rows=records(self.patch['blocks'][bid],NAMES);code={x['pc']:x for x in rows};pc=0;stack=[];locals=[];leave_point=0
  def popargs(count):
   if not count:return []
   value=stack[-count:];del stack[-count:];return value
  def push(value):stack.append(value)
  for _ in range(limit):
   row=code[pc];name,arg=row['name'],row['operand'];nextpc=pc+row['width']
   try:
    if name=='StackSpace':locals=self.initial_locals((arg&0xffffffff)>>16)
    elif name=='Ldarg':push(args[arg])
    elif name=='Ldarga':push(Ref(args,arg))
    elif name=='Ldloc':push(locals[arg])
    elif name=='Stloc':locals[arg]=stack.pop()
    elif name=='Ldloca':push(Ref(locals,arg))
    elif name.startswith('Ldind_'):push(stack.pop().get())
    elif name=='Initobj':stack.pop().set(None)
    elif name=='Ldsfld':
     assert arg<0;push(self.static_fields[~arg])
    elif name=='Stsfld':
     assert arg<0;self.static_fields[~arg]=stack.pop()
    elif name=='Ldstr':push(self.patch['strings'][arg])
    elif name=='Ldtype':push(self.type_value(arg))
    elif name=='Ldfld':push(self.field_get(stack.pop(),arg))
    elif name=='Stfld':
     value,owner=stack.pop(),stack.pop();self.field_set(owner,arg,value)
    elif name=='Ldnull':push(None)
    elif name=='Ldc_I4':push(arg)
    elif name=='Ldc_I8':push(row['value'])
    elif name=='Ldc_R4':push(struct.unpack('<f',struct.pack('<I',arg&0xffffffff))[0])
    elif name=='Ldc_R8':push(row['value'])
    elif name=='Neg':push(-stack.pop())
    elif name=='Conv_R4':push(float(stack.pop()))
    elif name=='Newarr':push([0]*stack.pop())
    elif name=='Ldlen':push(len(stack.pop()))
    elif name in ('Stelem_I1','Stelem_I4','Stelem_Ref'):
     value,index,array=stack.pop(),stack.pop(),stack.pop();array[index]=value&255 if name=='Stelem_I1'else value&0xffffffff if name=='Stelem_I4'else value
    elif name in ('Ldelem_U1','Ldelem_U4','Ldelem_Ref'):
     index,array=stack.pop(),stack.pop()
     if array is None:raise ManagedError('System.NullReferenceException')
     if index<0 or index>=len(array):raise ManagedError('System.IndexOutOfRangeException')
     push(array[index])
    elif name.startswith('Stind_'):
     value,ref=stack.pop(),stack.pop();ref.set(value)
    elif name=='Br':nextpc=pc+arg
    elif name=='Leave':leave_point=arg
    elif name=='Endfinally':
     if leave_point==0:raise stack.pop()
     if arg==-1:nextpc=leave_point;leave_point=0
     else:
      handler=self.patch['blocks'][bid]['handlers'][arg]
      if handler[2]<=leave_point<handler[3]:nextpc=leave_point;leave_point=0
      else:nextpc=handler[4]
    elif name=='Brtrue':
     if stack.pop():nextpc=pc+arg
    elif name=='Brfalse':
     if not stack.pop():nextpc=pc+arg
    elif name in ('Add','Sub','Mul','Div','Rem','Shl','Shr','Shr_Un','And','Or','Xor','Ceq','Clt','Cgt','Cgt_Un','Blt','Bgt','Bgt_Un','Ble','Bge','Ble_Un','Bge_Un','Beq','Bne_Un'):
     b,a=stack.pop(),stack.pop()
     if name=='Add':value=a+b
     elif name=='Sub':value=a-b
     elif name=='Mul':value=a*b
     elif name=='Div':value=a/b if isinstance(a,float)or isinstance(b,float)else int(a/b)
     elif name=='Rem':value=a%b
     elif name=='Shl':value=a<<(b&31)
     elif name=='Shr':value=a>>(b&63)
     elif name=='Shr_Un':value=(a&0xffffffffffffffff)>>(b&63)
     elif name=='And':value=a&b
     elif name=='Or':value=a|b
     elif name=='Xor':value=a^b
     elif name in ('Ceq','Beq'):value=a==b
     elif name in ('Clt','Blt'):value=a<b
     elif name in ('Cgt','Bgt'):value=a>b
     elif name in ('Cgt_Un','Bgt_Un'):value=(a&0xffffffffffffffff)>(b&0xffffffffffffffff)
     elif name=='Ble':value=a<=b
     elif name=='Bge':value=a>=b
     elif name in ('Ble_Un','Bge_Un'):
      if isinstance(a,float)or isinstance(b,float):value=math.isnan(a)or math.isnan(b)or(a<=b if name=='Ble_Un'else a>=b)
      else:value=(a&0xffffffffffffffff)<=(b&0xffffffffffffffff)if name=='Ble_Un'else(a&0xffffffffffffffff)>=(b&0xffffffffffffffff)
     else:value=a!=b
     if name.startswith('B'):
      if value:nextpc=pc+arg
     else:push(value)
    elif name=='Conv_U1':push(stack.pop()&255)
    elif name=='Conv_U4':push(stack.pop()&0xffffffff)
    elif name in ('Conv_U8','Conv_U'):push(stack.pop()&0xffffffffffffffff)
    elif name=='Conv_I8':
     value=int(stack.pop())&0xffffffffffffffff;push(value if value<0x8000000000000000 else value-0x10000000000000000)
    elif name=='Castclass':push(self.cast(stack.pop(),arg))
    elif name in ('Conv_I4','Nop','Box'):pass
    elif name=='Call':
     values=popargs((arg&0xffffffff)>>16);result=self.run(arg&65535,values,limit)
     returns={r['operand']for r in records(self.patch['blocks'][arg&65535],NAMES)if r['name']=='Ret'}
     assert len(returns)==1
     if next(iter(returns)):push(result)
    elif name in ('CallExtern','Newobj'):
     values=popargs((arg&0xffffffff)>>16);result=self.external(arg&65535,values);info=self.signatures[arg&65535]
     if name=='Newobj'or info['return_type']!='System.Void':push(result)
    elif name=='Ret':return stack.pop()if arg else None
    elif name=='Throw':raise stack.pop()
    elif name=='Pop':stack.pop()
    else:raise NotImplementedError((bid,pc,name))
   except ManagedError as exc:
    handlers=[h for h in self.patch['blocks'][bid]['handlers']if h[2]<=pc<h[3]and(h[0]==2 or h[0]==0 and self.exception_matches(h,exc))]
    if not handlers:raise
    handler=min(handlers,key=lambda h:h[3]-h[2])
    stack=[exc];nextpc=handler[4];leave_point=0
   pc=nextpc
  raise RuntimeError('VM_STEP_LIMIT')
