import re, json, pathlib, collections
BE=pathlib.Path(__file__).resolve().parent.parent/"backend"; FE=pathlib.Path(__file__).resolve().parent.parent/"frontend"/"src"
R=json.load(open("routes.json")); C=json.load(open("code.json"))
allr=R["routes"]+R["loop_routes"]
api=(BE/"routes/api.php").read_text()
use_fq={m.group(1).split("\\")[-1]:m.group(1) for m in re.finditer(r"use\s+(App\\Http\\Controllers\\[\w\\]+);",api)}
comps=[]
# controllers (by file)
for f in sorted((BE/"app/Http/Controllers").rglob("*.php")):
    t=f.read_text(errors="ignore")
    if f.name=="Controller.php": continue
    cls=re.search(r"class\s+(\w+)",t).group(1); ns=re.search(r"namespace\s+([\w\\]+);",t).group(1)
    fqcn=ns+"\\"+cls
    models=sorted(set(re.findall(r"use App\\Models\\(\w+);",t)))
    used=[m for m in models if re.search(r"\b"+m+r"::|new "+m+r"\b",t)]
    tables=sorted(set(re.findall(r"DB::table\(\s*['\"](\w+)['\"]",t)))
    methods=re.findall(r"public function (\w+)\(",t)
    routes=[r for r in allr if r["kind"]=="controller" and (r.get("fqcn")==fqcn or (r.get("fqcn") is None and r["controller"]==cls and cls=="AdminController"))]
    autoload_ok=(f.stem==cls)
    comps.append(dict(id="ctrl:"+str(f.relative_to(BE/"app/Http/Controllers")),type="controller",file=str(f.relative_to(BE)),declared_class=cls,fqcn=fqcn,file_stem=f.stem,
        autoload_ok=autoload_ok,routed=bool(routes) and autoload_ok,route_paths=sorted({r["path"] for r in routes}),route_count=len(routes),
        models_used=used,tables_used=tables,methods=methods,loc=t.count("\n")+1))
# models
for f in sorted((BE/"app/Models").glob("*.php")):
    t=f.read_text(errors="ignore"); cls=re.search(r"class\s+(\w+)",t).group(1)
    tb=re.search(r"\$table\s*=\s*'(\w+)'",t)
    fill=re.search(r"\$fillable\s*=\s*\[(.*?)\]",t,re.S)
    comps.append(dict(id="model:"+f.name,type="model",file=str(f.relative_to(BE)),declared_class=cls,table=tb.group(1) if tb else None,
        fillable=re.findall(r"'(\w+)'",fill.group(1)) if fill else []))
# frontend pages (routed in App.tsx)
fe=C["frontend"]
pages={"Home":"components/pages/Home.tsx","About":"components/pages/About.tsx","Services":"components/pages/Services.tsx","Portfolio":"components/pages/Portfolio.tsx","Contact":"components/pages/contact.tsx","Blog":"components/pages/blog.tsx","AdminLogin":"components/admin/AdminLogin.tsx","ForgotPassword":"components/admin/ForgotPassword.tsx","SimpleAdminPanel":"components/admin/SimpleAdminPanel.tsx","NewAdminPanel":"components/admin/NewAdminPanel.tsx"}
def trans(p,seen=None):
    seen=seen if seen is not None else set()
    if p in seen or p not in fe: return set()
    seen.add(p); eps=set(fe[p]["endpoints"])
    for i in fe[p]["imports"]: eps|=trans(i,seen)
    return eps
def norm_ep(e):
    e=e.replace("${API_URL}","")
    if not e.startswith("/"): e="/"+e
    return e
# endpoint -> controllers via route paths (strip params)
def pat(path): return re.sub(r"\{[^}]+\}","{}",path)
ep2ctrl=collections.defaultdict(set)
for r in allr:
    if r["kind"]=="controller": ep2ctrl[pat(r["path"])].add(r["fqcn"] if r.get("fqcn") else "AdminController")
for n,p in pages.items():
    eps=sorted({norm_ep(e) for e in trans(p)})
    ctr=sorted({c.split("\\")[-1] for e in eps for c in ep2ctrl.get(pat(e),[])})
    comps.append(dict(id="page:"+n,type="page",file="src/"+p,loc=fe[p]["loc"],endpoints=eps,endpoint_controllers=ctr))
json.dump(comps,open("components.json","w"),indent=1)
print(len(comps),collections.Counter(c["type"] for c in comps))
print("unroutable/unrouted controllers:")
for c in comps:
    if c["type"]=="controller" and not c["routed"]:
        print(" ",c["id"],"class",c["declared_class"],"autoload_ok",c["autoload_ok"],"routes",c["route_count"])
print("per-page controllers:")
for c in comps:
    if c["type"]=="page": print(" ",c["id"],c["endpoint_controllers"])
