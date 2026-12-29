import csv,json,zipfile,pathlib,sys,collections as C
base=pathlib.Path(sys.argv[1]); writer=csv.writer(sys.stdout); writer.writerow(['format','season','role','innings','runs','balls','outs','first10_runs','first10_balls','first10_zero','fifties','hundreds','starts_under_10','max_runs'])
for fm,fn in [('IPL','ipl_json.zip'),('T20I','t20s_male_json.zip'),('ODI','odis_male_json.zip'),('Test','tests_male_json.zip')]:
 g=C.defaultdict(lambda:[0]*11)
 with zipfile.ZipFile(base/fn) as z:
  for name in z.namelist():
   if not name.endswith('.json'):continue
   m=json.loads(z.read(name)); info=m['info']; ids=info['registry']['people']
   if 'b17e2f24' not in ids.values():continue
   year=info['dates'][0][:4]
   for inn in m['innings']:
    if inn.get('super_over'):continue
    order=[]; r=b=out=fr=fb=fz=0
    for over in inn['overs']:
     for d in over['deliveries']:
      for p in (d['batter'],d['non_striker']):
       if p not in order:order.append(p)
      out+=sum(ids[w['player_out']]=='b17e2f24' and w['kind'] not in ('retired hurt','retired not out') for w in d.get('wickets',[]))
      if ids[d['batter']]!='b17e2f24':continue
      v=d['runs']['batter']; r+=v
      if 'wides' in d.get('extras',{}):continue
      b+=1
      if b<=10:fr+=v;fb+=1;fz+=v==0
    p=next((p for p in order if ids[p]=='b17e2f24'),None)
    if not p:continue
    role='opener' if order.index(p)<2 else 'middle' if order.index(p)<5 else 'lower'
    for k in [(year,role),(year,'all'),('career',role),('career','all')]:
     a=g[k]
     vals=[1,r,b,out,fr,fb,fz,50<=r<100,r>=100,r<10]
     for j,v in enumerate(vals):a[j]+=v
     a[10]=max(a[10],r)
 for (year,role),v in sorted(g.items()):writer.writerow([fm,year,role,*v])
