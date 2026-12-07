"""Reversible ChaCha20 packing with local material; not a secret-key boundary.

The licensed core still uses independent, server-held AES/HMAC keys. This layer
only removes readable bootstrap constants from the distributed file at rest.
"""
import os,struct,zlib
from pathlib import Path

MASK=0xffffffff
def rotate(v,k):return((v<<k)|(v>>(32-k)))&MASK
def quarter(x,a,b,c,d):
    x[a]=(x[a]+x[b])&MASK;x[d]=rotate(x[d]^x[a],16)
    x[c]=(x[c]+x[d])&MASK;x[b]=rotate(x[b]^x[c],12)
    x[a]=(x[a]+x[b])&MASK;x[d]=rotate(x[d]^x[a],8)
    x[c]=(x[c]+x[d])&MASK;x[b]=rotate(x[b]^x[c],7)
def chacha20(data,key,nonce,counter=1):
    assert len(key)==32 and len(nonce)==12 and 0<=counter<=MASK
    state=[0x61707865,0x3320646e,0x79622d32,0x6b206574,*struct.unpack('<8I',key),counter,*struct.unpack('<3I',nonce)]
    result=bytearray()
    for offset in range(0,len(data),64):
        x=state[:]
        for _ in range(10):
            for indexes in [(0,4,8,12),(1,5,9,13),(2,6,10,14),(3,7,11,15),(0,5,10,15),(1,6,11,12),(2,7,8,13),(3,4,9,14)]:quarter(x,*indexes)
        stream=struct.pack('<16I',*((v+w)&MASK for v,w in zip(x,state)))
        result.extend(v^w for v,w in zip(data[offset:offset+64],stream));state[12]=(state[12]+1)&MASK
    return bytes(result)
def lua_bytes(data):return '"'+''.join('\\%03d'%v for v in data)+'"'
def packed_source(data,template=None,*,key=None,nonce=None):
    assert 0<len(data)<=4194304
    key=key or os.urandom(32);nonce=nonce or os.urandom(12)
    mask=os.urandom(32);left=struct.unpack('<8I',mask);right=[a^b for a,b in zip(left,struct.unpack('<8I',key))]
    ciphertext=chacha20(data,key,nonce);assert chacha20(ciphertext,key,nonce)==data
    source=(template or Path(__file__).resolve().parents[2]/'lua/static_loader.lua').read_text()
    values={'__PACK_A__':'{'+','.join(map(str,left))+'}',
            '__PACK_B__':'{'+','.join(map(str,right))+'}',
            '__PACK_NONCE__':'{'+','.join(map(str,struct.unpack('<3I',nonce)))+'}',
            '__PACK_DATA__':lua_bytes(ciphertext),'__PACK_CHECKSUM__':str(zlib.adler32(data))}
    for name,value in values.items():
        assert source.count(name)==1
        source=source.replace(name,value)
    return source
