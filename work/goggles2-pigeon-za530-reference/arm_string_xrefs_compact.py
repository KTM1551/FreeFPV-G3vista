from pathlib import Path
import struct,sys
from capstone import Cs,CS_ARCH_ARM,CS_MODE_ARM,CS_MODE_LITTLE_ENDIAN
BASE=0x10020000
p=Path(sys.argv[1]); b=p.read_bytes(); md=Cs(CS_ARCH_ARM,CS_MODE_ARM|CS_MODE_LITTLE_ENDIAN)
def findall(n):
 o=[];s=0
 while (i:=b.find(n,s))>=0:o.append(i);s=i+1
 return o
def ror(v,n):return ((v>>n)|(v<<(32-n)))&0xffffffff if n else v
def pro(off,limit=0x3000):
 for x in range(off&~3,max(-1,off-limit),-4):
  w=struct.unpack_from('<I',b,x)[0]
  if (w&0xFFFF4000)==0xE92D4000 or w==0xE52DE004:return x
 return None
def refs(target):
 out=[]
 for off in range(0,len(b)-4,4):
  w=struct.unpack_from('<I',b,off)[0]
  # ldr literal whose literal equals target
  if (w&0x0F7F0000)==0x051F0000:
   imm=w&0xfff; lit=off+8+(imm if w&(1<<23) else -imm)
   if 0<=lit<=len(b)-4 and struct.unpack_from('<I',b,lit)[0]==BASE+target:out.append((off,'ldr',lit))
  # ADR pseudo: add/sub rd,pc,#rotated immediate
  if (w&0x0E0F0000)==0x020F0000:
   opcode=(w>>21)&0xf
   if opcode in (2,4):
    imm=ror(w&0xff,((w>>8)&0xf)*2)
    val=(BASE+off+8+imm if opcode==4 else BASE+off+8-imm)&0xffffffff
    if val==BASE+target:out.append((off,'adr',None))
 return out
for arg in sys.argv[2:]:
 for so in findall(arg.encode()):
  print(f'{arg!r} string={so:#x} runtime={BASE+so:#x}')
  rs=refs(so); print(' refs:',', '.join(f'{o:#x}/{k}'+(f'/lit={lit:#x}' if lit is not None else '') for o,k,lit in rs) or '-')
  for o,k,lit in rs:
   s=pro(o); print(f'  ref={o:#x} runtime={BASE+o:#x} function~={s:#x} runtime~={BASE+s:#x}' if s is not None else f'  ref={o:#x} no-prologue')
   st=max(0,(s if s is not None and o-s<0x500 else o-0x18)); en=min(len(b),o+0x28)
   for ins in md.disasm(b[st:en],BASE+st):
    if ins.address>=BASE+o-0x10: print(('>>' if ins.address==BASE+o else '  ')+f' {ins.address:#010x}: {ins.mnemonic:7} {ins.op_str}')
