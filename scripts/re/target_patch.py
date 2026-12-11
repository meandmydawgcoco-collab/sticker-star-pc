# target_patch.py <code.bin>: Choose target's code for the game (EU 1.0). Reads your own game's code dump (loaded at
# 0x100000) only to check it's the version this is for, and prints Rust constants; nothing of the game's code is kept.
# The game's target picker (0x27fdec) keeps the entries of a target list whose "chosen" flag (+0x35 from the list) is
# set. It's called all the time, so it stays as it is (recompiled). battle_unit_auto_target (0x16c5f0), which only an
# attack's script calls, calls it at 0x16c608: that call goes to CAVE instead, in the zeros after the game's last
# function. When the game chose exactly one entry (flags are 0 or 1) and WANT (a word at its end) names a unit that's
# in the list and can be hit (+0x34), it moves "chosen" there, then goes on into the picker. WANT 0 = the game's pick.
import struct,sys,capstone
BASE=0x3d6bc0; END=0x3d7000
CALL_AT=0x16c608; PICKER=0x27fdec
COND=dict(eq=0,ne=1,ge=10,lt=11,gt=12,le=13,al=14)
OPS=dict(rsb=3,add=4,cmp=10,cmn=11,mov=13,mvn=15)
def imm8(v):
    v&=0xffffffff
    for rot in range(16):
        x=((v<<(2*rot))|(v>>(32-2*rot)))&0xffffffff if rot else v
        if x<256: return (rot<<8)|x
    raise ValueError(hex(v))
def dp(op,cond,rd,rn,op2):
    s=1 if op in('cmp','cmn') else 0
    if isinstance(op2,int): i,o=1,imm8(op2)
    else: i,o=0,(op2[1]<<7)|op2[0]   # (rm, lsl amount)
    return COND[cond]<<28|i<<25|OPS[op]<<21|s<<20|rn<<16|rd<<12|o
prog=[]
def I(*a): prog.append(a)
def lab(n): prog.append(('label',n))
# r0 = the list, r3 = its count; r1-r3, ip free, r4-r8 kept
I('push',[4,5,6,7,8])
I('dp','add','al',5,0,0xc400)
I('ldr','al',3,5,4,0)
I('ldrlit','al',1,'WANT')
I('dp','mov','al',2,0,0)
I('dp','mvn','al',7,0,0)            # r7: WANT's index, -1 none
I('dp','mov','al',8,0,0)            # r8: how many the game chose
lab('p1')
I('dp','cmp','al',0,2,(3,0))
I('b','ge','p1done')
I('dp','rsb','al',12,2,(2,3))
I('dp','add','al',12,0,(12,3))
I('ldr','al',4,12,0x35,1)
I('dp','add','al',8,8,(4,0))
I('ldr','al',4,12,4,0)
I('dp','cmp','al',0,4,(1,0))
I('ldr','eq',4,12,0x34,1)
I('dp','cmp','eq',0,4,1)
I('dp','mov','eq',7,0,(2,0))
I('dp','add','al',2,2,1)
I('b','al','p1')
lab('p1done')
I('dp','cmp','al',0,8,1)
I('b','ne','done')
I('dp','cmn','al',0,7,1)
I('b','eq','done')
I('dp','mov','al',2,0,0)
lab('p2')
I('dp','cmp','al',0,2,(3,0))
I('b','ge','done')
I('dp','rsb','al',12,2,(2,3))
I('dp','add','al',12,0,(12,3))
I('dp','cmp','al',0,2,(7,0))
I('dp','mov','eq',4,0,1)
I('dp','mov','ne',4,0,0)
I('str','al',4,12,0x35,1)
I('str','al',4,12,0x36,1)
I('dp','add','al',2,2,1)
I('b','al','p2')
lab('done')
I('pop',[4,5,6,7,8])
I('bto','al',PICKER)               # on into the game's picker, which returns to battle_unit_auto_target
lab('WANT'); I('word',0)
L={}; a=BASE
for p in prog:
    if p[0]=='label': L[p[1]]=a
    else: a+=4
words=[]; a=BASE
for p in prog:
    k=p[0]
    if k=='label': continue
    if k=='push': w=0xe92d0000|sum(1<<r for r in p[1])
    elif k=='pop': w=0xe8bd0000|sum(1<<r for r in p[1])
    elif k=='dp': w=dp(p[1],p[2],p[3],p[4],p[5])
    elif k in('ldr','str'):
        _,c,rd,rn,off,byte=p; w=COND[c]<<28|1<<26|1<<24|1<<23|byte<<22|(k=='ldr')<<20|rn<<16|rd<<12|off
    elif k=='ldrlit':
        _,c,rd,l=p; off=L[l]-(a+8); w=COND[c]<<28|1<<26|1<<24|(1<<23 if off>=0 else 0)|1<<20|15<<16|rd<<12|abs(off)
    elif k=='b':
        _,c,l=p; w=COND[c]<<28|0b101<<25|(((L[l]-(a+8))>>2)&0xffffff)
    elif k=='bto':
        _,c,dst=p; w=COND[c]<<28|0b101<<25|(((dst-(a+8))>>2)&0xffffff)
    elif k=='word': w=p[1]
    words.append(w); a+=4
assert a<=END
bl=lambda at,dst: 0xeb000000|(((dst-(at+8))>>2)&0xffffff)
md=capstone.Cs(capstone.CS_ARCH_ARM,capstone.CS_MODE_ARM)
blob=b''.join(struct.pack('<I',w) for w in words)
for i in md.disasm(blob[:-4],BASE): print(f"{i.address:x} {i.mnemonic} {i.op_str}",file=sys.stderr)
for i in md.disasm(struct.pack('<I',bl(CALL_AT,BASE)),CALL_AT): print(f"{i.address:x} {i.mnemonic} {i.op_str}",file=sys.stderr)
c=open(sys.argv[1],'rb').read()
was=struct.unpack_from('<I',c,CALL_AT-0x100000)[0]
assert was==bl(CALL_AT,PICKER), hex(was)
assert c[BASE-0x100000:END-0x100000].count(0)==END-BASE, 'cave not empty'
print(f"// {len(words)} words at {BASE:#x}, WANT at {L['WANT']:#x}")
print(f"const CALL_WAS: u32 = {bl(CALL_AT,PICKER):#010x};\nconst CALL_NOW: u32 = {bl(CALL_AT,BASE):#010x};")
print("const CAVE_CODE: [u32; %d] = ["%len(words)); print('    '+', '.join(f'{w:#010x}' for w in words)+',\n];')
