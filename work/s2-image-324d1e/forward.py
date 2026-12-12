"""Stand-alone forward encoder for the two audited no-filler MCS-6 packets."""
import numpy as np


def attach(value, poly):
    rem = int.from_bytes(value, 'big') << 24
    while rem.bit_length() > 24:
        rem ^= poly << (rem.bit_length()-25)
    return value + rem.to_bytes(3, 'big')


def rsc(bits):
    a = b = c = 0
    parity = []
    tail = []
    for i in range(len(bits)+3):
        u = int(bits[i]) if i < len(bits) else a ^ b
        v = u ^ a ^ b
        z = v ^ a ^ c
        if i < len(bits):
            parity.append(z)
        else:
            tail.extend([u,z])
        a,b,c = b,c,v
    assert a == b == c == 0
    return parity,tail


def rate_match(streams):
    d = len(streams[0]); rows = (d+31)//32
    perm = [int(f'{i:05b}'[::-1],2) for i in range(32)]
    order = [r*32+col for col in perm for r in range(rows)]
    v=[]
    for j, stream in enumerate(streams):
        padded=[-1]*(32*rows-d)+list(stream)
        v.append([padded[(a+(j==2))%len(padded)] for a in order])
    w=v[0]+[b for pair in zip(v[1],v[2]) for b in pair]
    k0=2*rows
    usable=[x for x in w[k0:]+w[:k0] if x>=0]
    return np.resize(usable,12000)


def encode(payload, seed, qm):
    # Both grant layouts transmit exactly 12,000 coded bits per code block.
    k,f1,f2,cbbytes={2:(3200,111,240,397),6:(5824,89,182,725)}[qm]
    assert len(payload)=={2:791,6:4347}[qm]
    tb=attach(payload,0x1864cfb)
    coded=[]
    for j in range(0,len(tb),cbbytes):
        u=np.unpackbits(np.frombuffer(attach(tb[j:j+cbbytes],0x1800063),dtype='u1'))
        i=np.arange(k)
        a,ta=rsc(u); b,tb_tail=rsc(u[(f1*i+f2*i*i)%k])
        tails=np.reshape(ta+tb_tail,(4,3)).T
        streams=[list(stream)+list(t) for stream,t in zip([u,a,b],tails)]
        coded.extend(rate_match(streams))
    # Explicit chip-time recurrences, independent of the receiver's state routine.
    first=[1]+[0]*30; second=[(seed>>i)&1 for i in range(31)]
    for i in range(1600+len(coded)-31):
        first.append(first[i]^first[i+3]);second.append(second[i]^second[i+1]^second[i+2]^second[i+3])
    bits=np.array(coded)^np.array(first[1600:])^np.array(second[1600:])
    return bits.reshape(10,1200,qm)


def oracle(payload, seed):
    signs=1-2*encode(payload,seed,2)
    return (signs[:,:,0]+1j*signs[:,:,1])/np.sqrt(2)
