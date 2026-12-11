"""Decode inline constants and switch data using upstream InjectFix VM layout."""
import struct

def records(block, names):
    a=block['instrs']; pc=0; out=[]
    while pc<len(a)//2:
        op,arg=a[pc*2:pc*2+2]; name=names.get(op,'UNKNOWN')
        r={'pc':pc,'opcode':op,'operand':arg,'name':name,'width':1}
        if name in ('Ldc_I8','Ldc_R8'):
            if pc+1>=len(a)//2:raise ValueError('truncated inline 64-bit constant')
            raw=struct.pack('<II',a[(pc+1)*2]&0xffffffff,a[(pc+1)*2+1]&0xffffffff)
            r.update(width=2,inline_hex=raw.hex(),value=struct.unpack('<q' if name=='Ldc_I8' else '<d',raw)[0])
        elif name=='Switch':
            if arg<0:raise ValueError('negative switch count')
            offsets=a[(pc+1)*2:(pc+1)*2+arg]
            if len(offsets)!=arg:raise ValueError('truncated switch table')
            r.update(width=1+(arg+1)//2,targets=[pc+v for v in offsets],fallthrough=pc+1+(arg+1)//2)
        out.append(r);pc+=r['width']
    if pc!=len(a)//2:raise ValueError('inline record extends beyond block')
    return out
