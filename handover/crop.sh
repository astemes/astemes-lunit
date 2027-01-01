#!/bin/bash
# crop.sh name x0 y0 x1 y1 [scale]
cd /tmp/claude-0/s/882481090479/scratchpad; python3 -c "
import sys;from PIL import Image
n,a,b,c,d=sys.argv[1],*map(int,sys.argv[2:6]);s=float(sys.argv[6]) if len(sys.argv)>6 else 1
i=Image.open(f't/shot_{n}.png').crop((a,b,c,d));i.resize((int(i.size[0]*s),int(i.size[1]*s)),0).save('c.png')" "$@"
