import re,base64,sys,glob,io,os
from PIL import Image
S=sys.argv[1]
os.makedirs(S+'/png',exist_ok=True)
for f in sorted(glob.glob(S+'/w/out/*.html')):
    h=open(f,encoding='utf-8',errors='replace').read()
    i=h.find('Block Diagram')
    t=h[i:] if i>0 else h
    ims=re.findall(r'base64,\s*([A-Za-z0-9+/=\s]{50,}?)["\']',t)
    b=os.path.basename(f)[:-5]
    sizes=[]
    for n,x in enumerate(ims[:60]):
        im=Image.open(io.BytesIO(base64.b64decode(x))); sizes.append(im.size)
        if n and im.size==(32,32): break
        if n==0 or im.size[0]>60: im.convert('RGB').save(f'{S}/png/{b}.{n}.png')
