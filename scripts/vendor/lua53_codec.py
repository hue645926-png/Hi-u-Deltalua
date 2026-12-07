"""Lua 5.3 little-endian chunks: stock and the supplied game's opcode order.

No execution or network access. Keeps constant types, nil source names and debug
records so unchanged custom chunks round-trip byte for byte.
"""
import struct

CUSTOM = 'move self add sub mul mod pow div idiv band bor bxor shl shr unm bnot not len concat jmp eq lt le test testset call tailcall return forloop forprep tforcall tforloop setlist closure vararg loadk loadkx loadbool loadnil getupval gettabup gettable settabup setupval settable newtable extraarg'.split()
STOCK = 'move loadk loadkx loadbool loadnil getupval gettabup gettable settabup setupval settable newtable self add sub mul mod pow div idiv band bor bxor shl shr unm bnot not len concat jmp eq lt le test testset call tailcall return forloop forprep tforcall tforloop setlist closure vararg extraarg'.split()

class Reader:
    def __init__(self, data):
        self.data, self.pos = data, 0

    def read(self, n):
        assert 0 <= n <= len(self.data) - self.pos, 'truncated chunk'
        result = self.data[self.pos:self.pos+n]
        self.pos += n
        return result

    def uint(self, n=4):
        return int.from_bytes(self.read(n), 'little')

    def string(self):
        size = self.uint(1)
        if size == 255:
            size = self.uint(self.size_t)
        return self.read(size-1) if size else None

    def proto(self):
        p = dict(source=self.string(), first=self.uint(), last=self.uint(),
                 params=self.uint(1), vararg=self.uint(1), stack=self.uint(1))
        p['tag'] = self.uint() if self.fmt == 1 else None
        p['code'] = [self.uint() for _ in range(self.uint())]
        constants = []
        for _ in range(self.uint()):
            tag = self.uint(1)
            if tag == 0:
                value = None
            elif tag == 1:
                value = self.uint(1)
            elif tag in (3, 19):
                value = self.read(8)  # retain exact numeric bits
            elif tag in (4, 20):
                value = self.string()
            else:
                raise ValueError(('constant tag', tag))
            constants.append((tag, value))
        p['constants'] = constants
        p['ups'] = [(self.uint(1), self.uint(1)) for _ in range(self.uint())]
        p['subs'] = [self.proto() for _ in range(self.uint())]
        p['lines'] = [self.uint() for _ in range(self.uint())]
        p['locals'] = [(self.string(), self.uint(), self.uint()) for _ in range(self.uint())]
        p['upnames'] = [self.string() for _ in range(self.uint())]
        return p

    def chunk(self):
        assert self.read(5) == b'\x1bLua\x53'
        self.fmt = self.uint(1)
        assert self.fmt in (0, 1)
        assert self.read(6) == b'\x19\x93\r\n\x1a\n'
        sizes = self.read(5)
        assert sizes[0] == 4 and sizes[2:] == b'\x04\x08\x08'
        self.size_t = sizes[1]
        assert self.size_t in (4, 8)
        assert self.read(8) == struct.pack('<q', 0x5678)
        assert self.read(8) == struct.pack('<d', 370.5)
        nups = self.uint(1)
        p = self.proto()
        assert self.pos == len(self.data), 'trailing bytes'
        return dict(proto=p, nups=nups, fmt=self.fmt, size_t=self.size_t)

def walk(p):
    yield p
    for child in p['subs']:
        yield from walk(child)

def dump(chunk, *, fmt=None, size_t=None, from_ops=None, to_ops=None):
    fmt = chunk['fmt'] if fmt is None else fmt
    size_t = chunk['size_t'] if size_t is None else size_t
    def u(v, size=4):
        return v.to_bytes(size, 'little')
    def string(s):
        if s is None:
            return b'\0'
        size = len(s) + 1
        return (u(size, 1) if size < 255 else b'\xff' + u(size, size_t)) + s
    def array(items, encode):
        return u(len(items)) + b''.join(encode(x) for x in items)
    index = 0
    def proto(p):
        nonlocal index
        tag = p['tag'] if p['tag'] is not None else 0x80000000 | index
        index += 1
        out = string(p['source']) + u(p['first']) + u(p['last'])
        out += bytes([p['params'], p['vararg'], p['stack']])
        if fmt == 1:
            out += u(tag)
        code = p['code']
        if from_ops is not None:
            code = [(w & ~63) | to_ops.index(from_ops[w & 63]) for w in code]
        out += array(code, u)
        def constant(c):
            t, value = c
            if t == 0:
                raw = b''
            elif t == 1:
                raw = u(value, 1)
            elif t in (3, 19):
                raw = value
            else:
                raw = string(value)
            return u(t, 1) + raw
        out += array(p['constants'], constant)
        out += array(p['ups'], lambda pair: bytes(pair))
        out += array(p['subs'], proto)
        out += array(p['lines'], u)
        out += array(p['locals'], lambda item: string(item[0]) + u(item[1]) + u(item[2]))
        out += array(p['upnames'], string)
        return out
    header = b'\x1bLua\x53' + u(fmt, 1) + b'\x19\x93\r\n\x1a\n'
    header += bytes([4, size_t, 4, 8, 8]) + struct.pack('<q', 0x5678) + struct.pack('<d', 370.5)
    return header + u(chunk['nups'], 1) + proto(chunk['proto'])

def to_custom(data):
    c = Reader(data).chunk()
    assert c['fmt'] == 0 and c['size_t'] == 8
    return dump(c, fmt=1, size_t=4, from_ops=STOCK, to_ops=CUSTOM)

def to_stock(data):
    return dump(Reader(data).chunk(), fmt=0, size_t=8, from_ops=CUSTOM, to_ops=STOCK)
