import ctypes,os,struct,sys,time,select,glob,collections
# ino.py seconds dir... : log opens (host side, bind mount)
lc=ctypes.CDLL(None,use_errno=True); fd=lc.inotify_init1(0o4000); w={}
for d in sys.argv[2:]:
  n=lc.inotify_add_watch(fd,d.encode(),0x20); w[n]=os.path.basename(d)
t0=None;end=time.time()+float(sys.argv[1]); ev=[]
while time.time()<end:
  if not select.select([fd],[],[],.5)[0]: continue
  b=os.read(fd,65536);o=0;now=time.time()
  while o<len(b):
    wd,m,c,l=struct.unpack_from('iIII',b,o); nm=b[o+16:o+16+l].rstrip(b'\0').decode(); o+=16+l
    t0=t0 or now; ev.append((round(now-t0,3),w[wd],nm))
for d in sorted(set(e[1] for e in ev)):
  for f in sorted(set(e[2] for e in ev if e[1]==d)):
    ts=[e[0] for e in ev if e[1]==d and e[2]==f]; g=[ts[0]] if ts else []
    for t in ts:
      if t-g[-1]>.03: g.append(t)
    print(d,'|',f,len(ts),'bursts at',g)
