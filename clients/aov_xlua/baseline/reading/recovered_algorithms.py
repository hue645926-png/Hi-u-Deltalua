"""Các thuật toán thuần đã chép lại theo đúng VM HeroSkin_4 để học và đối chiếu.

Test chạy các hàm này cạnh bytecode gốc/đã assemble. Đây không phải client gọi server.
"""
XOR_KEY=bytes.fromhex('39b7b450cb9faa0987e11d05d45f0a3fcc1580ff07e98de41b3fa396a22730d5')
DOTNET_WHITESPACE='\t\n\v\f\r \u0085\u00a0\u1680'+''.join(chr(i)for i in range(0x2000,0x200b))+'\u2028\u2029\u202f\u205f\u3000'

def hex_nibble(character):
    """VM4: ký tự hợp lệ cho 0..15. Nhánh cuối gốc không kiểm tra A..F."""
    code=ord(character)if isinstance(character,str)else character
    if ord('0')<=code<=ord('9'):
        return code-ord('0')
    if ord('a')<=code<=ord('f'):
        return code-ord('a')+10
    return code-ord('A')+10

def decode_literal(encoded):
    """VM3: hex -> XOR khóa lặp 32 byte -> UTF-8; chuỗi rỗng/độ dài lẻ trả rỗng."""
    if not encoded or len(encoded)%2:
        return ''
    raw=bytearray()
    for index in range(len(encoded)//2):
        high=hex_nibble(encoded[index*2])
        low=hex_nibble(encoded[index*2+1])
        value=((high<<4)|low)&255
        raw.append(value^XOR_KEY[index%len(XOR_KEY)])
    result=raw.decode('utf-8',errors='replace')
    raw[:]=bytes(len(raw))
    return result

def escape_lua_string(value):
    """VM34: chuẩn bị nội dung đặt giữa hai dấu nháy đơn của đoạn Lua."""
    if not value:
        return ''
    result=[]
    for char in value:
        if char=='\\':result.append('\\\\')
        elif char=="'":result.append("\\'")
        elif char=='\n':result.append('\\n')
        elif char=='\r':continue
        else:result.append(char)
    return ''.join(result)

def looks_like_license_key(value):
    """VM32 chỉ nhận diện key để chặn gửi nhầm ra chat; chưa xác thực bản quyền."""
    if not value or not 10<=len(value)<=56:
        return False
    has_dash=False
    for char in value:
        if char=='-':has_dash=True
        elif not('0'<=char<='9'or 'A'<=char<='Z'or 'a'<=char<='z'or char=='_'):
            return False
    return has_dash and value.upper().startswith(('AOV-','ACT-','KEY-','VIP-','TEST-','LMHT-'))

def parse_key_command(text):
    """VM39 trả (nội dung key, là lệnh tường minh). None nghĩa là chat bình thường."""
    if not text:
        return None,False
    value=text.strip(DOTNET_WHITESPACE)
    if not value:
        return None,False
    folded=value.lower()
    if folded.startswith(('/key ','!key ')):
        return value[5:].strip(DOTNET_WHITESPACE),True
    if folded in ('/key','!key','/status','!status','/checkkey'):
        return '',True
    if looks_like_license_key(value):
        return value,False
    return None,False

def bytes_to_limbs(block):
    """VM11: 256 byte big-endian -> 64 limb uint32, limb thấp nằm trước."""
    assert len(block)==256
    return [int.from_bytes(block[252-i*4:256-i*4],'big')for i in range(64)]

def limbs_to_bytes(limbs):
    """VM14: phép đổi ngược; không đổi byte order khi đóng gói."""
    assert len(limbs)==64
    return b''.join((value&0xffffffff).to_bytes(4,'big')for value in reversed(limbs))

def montgomery_multiply(a,b,modulus,inverse):
    """VM13: (a*b*R^-1) mod n, R=2^2048, bằng 64 limb uint32.

    inverse = -n[0]^-1 mod 2^32. Chép lại các vòng carry/reduce của VM,
    không thay bằng pow để còn đọc và đối chiếu từng bước.
    """
    mask=0xffffffff
    t=[0]*66
    for i in range(64):
        carry=0
        for j in range(64):
            total=t[j]+a[i]*b[j]+carry
            t[j]=total&mask
            carry=total>>32
        total=t[64]+carry
        t[64]=total&mask
        t[65]=total>>32
        factor=(t[0]*inverse)&mask
        carry=(t[0]+factor*modulus[0])>>32
        for j in range(1,64):
            total=t[j]+factor*modulus[j]+carry
            t[j-1]=total&mask
            carry=total>>32
        total=t[64]+carry
        t[63]=total&mask
        t[64]=t[65]+(total>>32)
        t[65]=0
    difference=[0]*64
    borrow=0
    for i in range(64):
        value=t[i]-modulus[i]-borrow
        difference[i]=value&mask
        borrow=int(value<0)
    return difference if t[64]>0 or borrow==0 else t[:64]

def rsa_wrap_exchange_key(message,random_padding,modulus,r_squared,inverse=230750563):
    """VM10: padding 00 02 PS 00 M, mũ RSA 65537, trả chuỗi hex 256 byte.

    Giữ nhánh thay byte 0 của PS bằng (index&126)|1 như file gốc.
    random_padding là byte do RNG cấp, được truyền vào để test có thể lặp lại.
    """
    count=253-len(message)
    assert len(random_padding)==count
    padded=bytearray(256)
    padded[1]=2
    for i,value in enumerate(random_padding):
        padded[2+i]=value if value else((i&126)|1)
    padded[3+count:]=message
    n=bytes_to_limbs(modulus)
    squared=bytes_to_limbs(r_squared)
    base=montgomery_multiply(bytes_to_limbs(padded),squared,n,inverse)
    result=base
    for _ in range(16):
        result=montgomery_multiply(result,result,n,inverse)
    result=montgomery_multiply(result,base,n,inverse)
    result=montgomery_multiply(result,[1]+[0]*63,n,inverse)
    return limbs_to_bytes(result).hex()
