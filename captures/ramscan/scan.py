import numpy as np, glob
for f in sorted(glob.glob("m_0x*.bin")):
    b = np.fromfile(f, dtype=np.uint8)
    frac0=(b==0).mean(); fracFF=(b==255).mean()
    h=np.bincount(b,minlength=256)/b.size; ent=-(h[h>0]*np.log2(h[h>0])).sum()
    print(f"\n{f}: zero={frac0:.2f} 0xFF={fracFF:.2f} byteEntropy={ent:.2f}/8")
    s16=b.view('<i2').astype(np.float32); blk=32768; flags=[]
    for i in range(0,s16.size-blk,blk):
        w=s16[i:i+blk]; nz=w[np.abs(w)>0]
        if nz.size<blk//2: continue
        p95=np.percentile(np.abs(nz),95)+1e-9; wn=w/p95
        g=np.round((wn*7+7)/2); frac_grid=np.mean(np.abs(((wn*7+7)/2)-g)<0.15)
        if 0.15<p95<30000 and frac_grid>0.55 and np.std(wn)>0.2:
            flags.append((hex(i*2),round(float(frac_grid),2),round(float(p95),1)))
    print(f"  QAM-grid-like 64KB blocks: {len(flags)} {flags[:6]}")
    c=b.view('<i2').astype(np.float32)[:65536]; mag=np.abs(c[0::2]+1j*c[1::2]); mag=mag-mag.mean()
    ac=np.correlate(mag,mag,'full')[mag.size-1:]; ac=ac/(ac[0]+1e-9)
    print("  autocorr", {lag:round(float(ac[lag]),3) for lag in (1200,1387,2048,4904) if lag<ac.size})
