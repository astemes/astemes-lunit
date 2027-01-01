import sys
from PIL import Image,ImageDraw,ImageFont,ImageChops
# ba.py out  label=png ...
def trim(im):
  im=im.convert('RGB'); bb=ImageChops.difference(im,Image.new('RGB',im.size,'white')).getbbox(); return im.crop(bb)
F=ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf',22) if __import__('os').path.exists('/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf') else ImageFont.load_default(22)
it=[(a.split('=')[0],trim(Image.open('png/'+a.split('=')[1]+'.png'))) for a in sys.argv[2:]]
w=max(i.width for _,i in it)+40; h=sum(i.height+70 for _,i in it)
o=Image.new('RGB',(w,h),'white'); d=ImageDraw.Draw(o); y=0
for l,i in it:
  d.rectangle((0,y,w,y+36),fill='#24292f'); d.text((14,y+5),l,fill='white',font=F); o.paste(i,(20,y+50)); y+=i.height+70
o.save(sys.argv[1],optimize=True); print(sys.argv[1],o.size)
