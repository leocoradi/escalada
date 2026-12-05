# Gera assets/fundo/marmore.png: a textura de mármore do fundo (doc 14, seção 6).
# O alfa é a força do veio ou da nuvem; a cor vem do tema (corDoMarmore).
# Rodar da raiz do repositório: python3 tool/marmore/gerar_marmore.py (numpy e Pillow).
import numpy as np
from PIL import Image
W,H=540,1200
rng=np.random.default_rng(7)
def ruido(cel):
    g=rng.random((H//cel+3, W//cel+3)).astype(np.float32)
    im=Image.fromarray((g*255).astype(np.uint8)).resize(((W//cel+3)*cel,(H//cel+3)*cel),Image.BICUBIC)
    return np.asarray(im,dtype=np.float32)[:H,:W]/255
def fractal(cel0,oit):
    s=np.zeros((H,W),np.float32); a=1; t=0
    for i in range(oit):
        s+=a*ruido(max(2,cel0>>i)); t+=a; a*=.5
    return s/t
y,x=np.mgrid[0:H,0:W].astype(np.float32)
def veio(ang,freq,forca,cel,pot,seed_shift=0):
    t=fractal(cel,4)
    d=(x*np.cos(ang)+y*np.sin(ang))
    v=np.abs(np.sin(d*freq+t*forca))
    return (1-v)**pot
grande=veio(0.95,0.004,4.2,420,18)      # veios principais, finos
medio=veio(0.6,0.009,3.4,300,30)*.45   # cruzados, mais fracos
nuvem=fractal(260,5); nuvem=np.clip((nuvem-.4)*2.0,0,1)**1.4*.5
fino=veio(1.2,0.02,2.5,200,70)*.3
# halo: veio principal desfocado em volta
halo=np.asarray(Image.fromarray((grande*255).astype(np.uint8)).resize((W//6,H//6),Image.BILINEAR).resize((W,H),Image.BICUBIC),np.float32)/255*.6
a=np.clip(nuvem+halo+grande+medio+fino,0,1)
out=np.dstack([np.full((H,W),255,np.uint8),(a*255).astype(np.uint8)])
Image.fromarray(out,'LA').save('assets/fundo/marmore.png',optimize=True)
# prévia sobre basalto
base=np.array([19,22,27],np.float32); m=np.array([216,215,210],np.float32)
prev=base+(m-base)*(a[...,None]*.22)
Image.fromarray(prev.astype(np.uint8)).save('/tmp/previa-marmore.png')
print(a.mean(), a.max())
