
i=0; for p in "$@"; do docker exec -e DISPLAY=:99 g1 bash -c 'w=$(xdotool search --onlyvisible --name "Could Be Test Case.vi Front"); xdotool windowactivate $w; sleep .3; xdotool mousemove 90 127 click 1; sleep .2; xdotool key ctrl+Home; sleep .1; xdotool key ctrl+shift+End; sleep .1; xdotool key BackSpace; sleep .1; xdotool type --delay 12 "'"$p"'"; sleep .2; xdotool mousemove 300 280 click 1; sleep .3; xdotool mousemove 66 54 click 1; sleep 1.2'; W=.2 ./gui.sh g1 true; ./crop.sh g1 0 0 683 150 .9; cp c.png t/gt_$i.png; i=$((i+1)); done
python3 - "$@" <<'P'
import sys
from PIL import Image,ImageDraw
n=len(sys.argv)-1;o=Image.new('RGB',(1240,(n+1)//2*155),'white');d=ImageDraw.Draw(o)
for i in range(n):
  o.paste(Image.open(f't/gt_{i}.png'),(i%2*620,i//2*155+18));d.text((i%2*620,i//2*155+3),sys.argv[i+1][-95:],fill='red')
o.save('c.png')
P
