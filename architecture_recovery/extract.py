import re, json, pathlib, collections
BE=pathlib.Path(__file__).resolve().parent.parent/"backend"; FE=pathlib.Path(__file__).resolve().parent.parent/"frontend"/"src"
edges=[]; routes=[]

# ---------- routes (api.php) ----------
src=(BE/"routes/api.php").read_text(errors="ignore").splitlines()
tables=[]
txt="\n".join(src)
m=re.search(r"\$otherTables\s*=\s*\[(.*?)\];",txt,re.S)
if m: tables=re.findall(r"'(\w+)'",m.group(1))
stack=[]  # (kind,value,depth)
depth=0
call=re.compile(r"Route::(get|post|put|patch|delete|options)\(\s*'([^']*)'\s*,\s*(.*)")
ctrl_re=re.compile(r"\[\s*([\w\\]+)::class\s*,\s*'(\w+)'\s*\]")
use_map={}
for l in src:
    mm=re.match(r"use\s+([\w\\]+\\(\w+));",l)
    if mm: use_map[mm.group(2)]=mm.group(1)
in_loop=False
for i,l in enumerate(src,1):
    s=l.strip()
    if s.startswith("//") or s.startswith("*") or s.startswith("/*") or s.startswith("|"): continue
    pm=re.search(r"Route::prefix\('(\w+)'\)->group",s)
    if pm: stack.append(("prefix",pm.group(1),depth))
    if "Route::middleware('auth:sanctum')->group" in s: stack.append(("mw","auth:sanctum",depth))
    if s.startswith("foreach ($otherTables"): in_loop=True; loop_start=i
    depth+=s.count("{")-s.count("}")
    while stack and depth<=stack[-1][2] and s.startswith("}"): stack.pop()
    cm=call.search(s)
    if not cm: continue
    meth,path,rest=cm.groups()
    prefix="/".join(v for k,v,_ in stack if k=="prefix")
    mw=[v for k,v,_ in stack if k=="mw"]
    full="/"+("/".join(x for x in [prefix,path.strip("/")] if x))
    c=ctrl_re.search(rest)
    r=dict(method=meth.upper(),path=full,line=i,mw=mw,kind="closure")
    if c:
        r.update(kind="controller",controller=c.group(1).split("\\")[-1],fqcn=use_map.get(c.group(1).split("\\")[-1],c.group(1)),action=c.group(2))
    if "AdminController" in rest or in_loop:
        pass
    routes.append(r)
# closures: collect DB::table inside each closure body
body=src
for r in routes:
    if r["kind"]=="closure":
        seg=[]; j=r["line"]-1; d=0; started=False
        while j<len(body):
            seg.append(body[j]); d+=body[j].count("{")-body[j].count("}")
            if "{" in body[j]: started=True
            if started and d<=0: break
            j+=1
        t=set(re.findall(r"DB::table\('(\w+)'\)","\n".join(seg)))
        r["tables"]=sorted(t)
# loop routes: expand
loop_routes=[]
for t in tables:
    for meth,p,act in [("GET","/"+t,"index"),("GET","/"+t+"/{id}","show"),("POST","/"+t,"store"),("PUT","/"+t+"/{id}","update"),("DELETE","/"+t+"/{id}","destroy")]:
        if t=="appointments" and meth=="GET" and act=="index":
            loop_routes.append(dict(method=meth,path=p,kind="closure",tables=["appointments"],loop=True,mw=[]))
        else:
            loop_routes.append(dict(method=meth,path=p,kind="controller",controller="AdminController",action=act,tables=[t],loop=True,mw=[]))
# remove loop-internal lines from direct list (they are within foreach region)
for r in routes: r["loop"]=False
json.dump(dict(routes=routes,loop_routes=loop_routes,tables=tables),open("routes.json","w"),indent=1)
print("direct route calls:",len(routes),"loop-generated:",len(loop_routes),"tables:",tables)
