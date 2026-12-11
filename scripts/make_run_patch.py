# the edits from the game's btl_mario.bin to the one compiled w/ the run's rating sounds, for the remaster to apply
# to the player's own file: magic, original length, original FNV-1a 64, then per edit: at (word), cut (words),
# put (words) and the put words
import struct,difflib,sys
orig=open(sys.argv[1],'rb').read(); new=open(sys.argv[2],'rb').read()
W=lambda d:[struct.unpack_from('<I',d,i)[0] for i in range(0,len(d),4)]
a,b=W(orig),W(new)
h=0xcbf29ce484222325
for byte in orig: h=((h^byte)*0x100000001b3)&0xFFFFFFFFFFFFFFFF
out=bytearray(b'RUNS'+struct.pack('<IQ',len(orig),h))
ops=[o for o in difflib.SequenceMatcher(None,a,b,autojunk=False).get_opcodes() if o[0]!='equal']
out+=struct.pack('<I',len(ops))
for tag,i1,i2,j1,j2 in ops:
    out+=struct.pack('<III',i1,i2-i1,j2-j1)+b''.join(struct.pack('<I',x) for x in b[j1:j2])
open(sys.argv[3],'wb').write(out)
print(len(ops),'edits',len(out),'bytes')
