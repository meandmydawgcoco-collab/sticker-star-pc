# userfuncs.py <code.bin dump at 0x100000>: the KSM script functions (name -> native code) from KSM::allUserFuncs (0x4804b0, see leaflitter)
import struct,sys
# usage: userfuncs.py code.bin heap.bin (heap dumped from 0x08000000)
regions=[(0x100000,open(sys.argv[1],'rb').read()),(0x08000000,open(sys.argv[2],'rb').read())]
def find(a):
    for b,d in regions:
        if a is not None and b<=a<b+len(d)-4: return b,d
    return None,None
def u32(a):
    b,d=find(a); return struct.unpack_from('<I',d,a-b)[0] if d else None
def cstr(a):
    b,d=find(a)
    if not d: return None
    e=d.index(b'\0',a-b); return d[a-b:e].decode('latin1')
out=[]
for i in range(512):
    e=u32(0x4804b0+4*i); seen=0
    while e and seen<64:
        n=cstr(u32(e)); out.append((n,u32(e+8),u32(e+4),u32(e+12))); e=u32(e+16); seen+=1
for n,f,a,b in sorted(out,key=lambda t:str(t[0])): print(f"{f:#010x} {a} {b} {n}" if f is not None else f"? {n}")
print(len(out),'funcs',file=sys.stderr)
