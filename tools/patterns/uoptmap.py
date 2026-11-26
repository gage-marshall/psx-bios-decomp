import sys,re,struct
sys.path.insert(0,'tools/sgi'); from ecoff import ECOFF
import rabbitizer
e=ECOFF('ref/irix4-root/usr/lib/uopt')
secs={n:(v,s,d) for n,v,s,d in e.sections}
tv,ts,td=secs['.text']
# collect all initialised data sections
datas=[(v,d) for n,v,s,d in e.sections if d and n!='.text']
def find_strings(pat):
    out=[]
    for v,d in datas:
        for m in re.finditer(pat,d): out.append((v+m.start(),m.group(0)))
    return out
mods=find_strings(rb'uopt[a-z0-9]*\.p')
addr2mod={}
for a,s in mods: addr2mod[a]=s.decode()
# scan text for lui/addiu (or lui/ori) pairs forming those addresses
words=struct.unpack('>%dI'%(len(td)//4),td)
refs={}
hi={}
for k,w in enumerate(words):
    i=rabbitizer.Instruction(w,tv+4*k)
    op=i.getOpcodeName()
    if op=='lui': hi[i.rt.value]=(i.getProcessedImmediate()<<16, k)
    elif op in ('addiu','ori') and i.rs.value in hi:
        base,_=hi[i.rs.value]
        imm=i.getProcessedImmediate()
        a=(base+imm)&0xFFFFFFFF if op=='addiu' else base|imm
        if a in addr2mod: refs.setdefault(addr2mod[a],[]).append(tv+4*k)
for m in sorted(refs,key=lambda m:min(refs[m])):
    r=refs[m]; print('%-14s %3d refs  text %08x..%08x'%(m,len(r),min(r),max(r)))
print('text', hex(tv), hex(tv+ts))

# call targets (jal) across all text, with call counts
targets={}
for k,w in enumerate(words):
    if (w>>26)==3:
        t=((tv+4*k)&0xF0000000)|((w&0x03FFFFFF)<<2)
        targets[t]=targets.get(t,0)+1
import os
LO,HI=int(os.environ.get('LO','409400'),16),int(os.environ.get('HI','40eb1c'),16)
ks=sorted(t for t in targets if LO<=t<HI)
print('functions in kill module:',len(ks))
for n,t in enumerate(ks):
    end=ks[n+1] if n+1<len(ks) else HI
    print('  %08x size %5d  callers %3d'%(t,end-t,targets[t]))
