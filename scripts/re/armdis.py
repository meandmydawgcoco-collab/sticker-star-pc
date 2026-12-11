# dis.py <code.bin> <addr hex> <len hex> [thumb]: ARM disassembly of the game's code dump (loaded at 0x100000)
import capstone,struct,sys
c=open(sys.argv[1],'rb').read(); base=0x100000
a=int(sys.argv[2],16); n=int(sys.argv[3],16)
md=capstone.Cs(capstone.CS_ARCH_ARM,capstone.CS_MODE_THUMB if len(sys.argv)>4 else capstone.CS_MODE_ARM)
md.skipdata=True
for i in md.disasm(c[a-base:a-base+n],a):
    s=f"{i.address:x} {i.mnemonic} {i.op_str}"
    if i.mnemonic.startswith('ldr') and '[pc' in i.op_str:
        off=int(i.op_str.split('#')[1].rstrip(']!'),16) if '#' in i.op_str else 0
        lit=(i.address+8 if len(sys.argv)<=4 else (i.address+4)&~3)+off
        if base<=lit<base+len(c): s+=f"  ; ={struct.unpack_from('<I',c,lit-base)[0]:#x}"
    print(s)
