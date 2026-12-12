from pathlib import Path
import struct,sys
from capstone import *
p=Path(sys.argv[1]); val=int(sys.argv[2],0); field=int(sys.argv[3],0); base=0x10020000;b=p.read_bytes();md=Cs(CS_ARCH_ARM,CS_MODE_ARM|CS_MODE_LITTLE_ENDIAN)
lits=[]
for o in range(0,len(b)-3,4):
 if struct.unpack_from('<I',b,o)[0]==val:lits.append(o)
print('literals',*[hex(x) for x in lits])
refs=[]
for o in range(0,len(b)-3,4):
 w=struct.unpack_from('<I',b,o)[0]
 if (w&0x0f7f0000)==0x051f0000:
  imm=w&0xfff;lit=o+8+(imm if w&(1<<23) else -imm)
  if lit in lits:refs.append(o)
print('ldr refs',*[hex(x) for x in refs])
for o in refs:
 chunk=list(md.disasm(b[o:o+0x50],base+o))
 uses=[i for i in chunk if f'#{field:#x}' in i.op_str]
 if uses:
  print(f'\nref {o:#x} runtime {base+o:#x}')
  for i in chunk:print(f'{i.address:#010x}: {i.mnemonic:7} {i.op_str}')
