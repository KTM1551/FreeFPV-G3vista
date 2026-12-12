from pathlib import Path
import struct, sys
from capstone import Cs,CS_ARCH_ARM,CS_MODE_ARM,CS_MODE_LITTLE_ENDIAN
BASE=0x10020000
p=Path(sys.argv[1]); b=p.read_bytes()
md=Cs(CS_ARCH_ARM,CS_MODE_ARM|CS_MODE_LITTLE_ENDIAN); md.detail=False

def allfind(needle):
 out=[];s=0
 while True:
  i=b.find(needle,s)
  if i<0:return out
  out.append(i);s=i+1

def prologues_before(off,limit=0x4000):
 out=[]
 for x in range(off&~3,max(-1,(off-limit)&~3),-4):
  w=struct.unpack_from('<I',b,x)[0]
  # stmdb sp!, {...,lr} or push-like v5
  if (w & 0xFFFF4000)==0xE92D4000 or w in (0xE52DE004,):
   out.append(x)
   if len(out)>=5:return out
 return out

def ldr_xrefs(litoff):
 out=[]
 for off in range(0,len(b)-4,4):
  w=struct.unpack_from('<I',b,off)[0]
  # A32 LDR immediate, preindexed, rn=pc, not byte. Any condition.
  if (w & 0x0F7F0000)==0x051F0000:
   imm=w&0xfff
   target=off+8+(-imm if (w&(1<<23))==0 else imm)
   if target==litoff:out.append(off)
 return out

def show(name):
 ns=name.encode(); soffs=allfind(ns)
 print(f'\n## {name} string_offsets={list(map(hex,soffs))}')
 for so in soffs:
  ptr=struct.pack('<I',BASE+so)
  lits=allfind(ptr)
  print(f' string@{so:#x} addr={BASE+so:#x} literals={list(map(hex,lits))}')
  for lit in lits:
   xs=ldr_xrefs(lit)
   print(f'  literal@{lit:#x} xrefs={list(map(hex,xs))}')
   for x in xs:
    pros=prologues_before(x)
    print(f'   xref@{x:#x} addr={BASE+x:#x} prologues={[hex(v) for v in pros]}')
    start=pros[0] if pros and x-pros[0]<0x1000 else max(0,x-0x20)
    end=min(len(b),x+0x34)
    for ins in md.disasm(b[start:end],BASE+start):
     mark='>>' if ins.address==BASE+x else '  '
     print(f'    {mark} {ins.address:#010x}: {ins.mnemonic:8} {ins.op_str}')
for n in sys.argv[2:]:show(n)
