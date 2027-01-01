# keep original class file, insert only the new method (private)
import subprocess,re
p="source/Framework/Parallel Test Runner/Parallel Test Runner.lvclass"
W='/tmp/claude-0/s/882481090479/scratchpad/wt/gui/'
orig=subprocess.check_output(['git','-C',W,'show','HEAD:'+p]); new=open(W+p,'rb').read().replace(b'\r\n',b'\n')
m=re.search(rb'\t<Item Name="Get Number of Runners.vi".*?\n\t</Item>\n',new,re.S)
if not m: m=re.search(rb'\t\t<Item Name="Get Number of Runners.vi".*?\n\t\t</Item>\n',new,re.S); it=m.group(0)
else:
  it=b''.join(b'\t'+l+b'\n' for l in m.group(0).split(b'\n')[:-1])
it=it.replace(b'MethodScope" Type="UInt">1<',b'MethodScope" Type="UInt">2<').replace(b'\n',b'\r\n')
k=b'\t\t<Item Name="Group by Parent.vi"'; assert orig.count(k)==1
open(W+p,'wb').write(orig.replace(k,it+k))
