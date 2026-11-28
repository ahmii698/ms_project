import re, json, pathlib, collections
BE=pathlib.Path(__file__).resolve().parent.parent/"backend"; FE=pathlib.Path(__file__).resolve().parent.parent/"frontend"/"src"
R=json.load(open("routes.json"))
allr=R["routes"]+R["loop_routes"]
print("total",len(allr))
print("closure direct:",sum(1 for r in R["routes"] if r["kind"]=="closure"),"closure w/ DB::table:",sum(1 for r in R["routes"] if r["kind"]=="closure" and r.get("tables")))
print("loop closure:",sum(1 for r in R["loop_routes"] if r["kind"]=="closure"))
print("sanctum routes:",[ (r["method"],r["path"]) for r in allr if r["mw"]])
# controllers
ctrls={}
for f in (BE/"app/Http/Controllers").rglob("*.php"):
    t=f.read_text(errors="ignore")
    cls=re.search(r"class\s+(\w+)",t).group(1)
    ns=re.search(r"namespace\s+([\w\\]+);",t).group(1)
    models=sorted(set(re.findall(r"use App\\Models\\(\w+);",t)))
    used=[m for m in models if re.search(r"\b"+m+r"::|new "+m+r"\b|"+m+r"\s+\$",t)]
    dbt=sorted(set(re.findall(r"DB::table\(\s*['\"](\w+)['\"]",t)))
    methods=re.findall(r"public function (\w+)\(",t)
    ctrls[cls]=dict(file=str(f.relative_to(BE)),ns=ns,models=used,tables=dbt,methods=methods,loc=t.count("\n")+1,generic=bool(re.search(r"\$table\b",t)) and cls=="AdminController")
models={}
for f in (BE/"app/Models").glob("*.php"):
    t=f.read_text(errors="ignore")
    cls=re.search(r"class\s+(\w+)",t).group(1)
    tb=re.search(r"\$table\s*=\s*'(\w+)'",t)
    models[cls]=dict(file=str(f.relative_to(BE)),table=tb.group(1) if tb else None,fillable=len(re.findall(r"'\w+'",re.search(r"\$fillable\s*=\s*\[(.*?)\]",t,re.S).group(1))) if re.search(r"\$fillable",t) else 0)
# frontend
def resolve(base,imp):
    p=(base.parent/imp).resolve()
    for ext in (".tsx",".jsx",".ts",".js","/index.tsx","/index.jsx"):
        q=pathlib.Path(str(p)+ext)
        if q.exists(): return q
    return None
fe={}
for f in list(FE.rglob("*.tsx"))+list(FE.rglob("*.jsx")):
    t=f.read_text(errors="ignore"); rel=str(f.relative_to(FE))
    imps=[]
    for m in re.finditer(r"import\s+(?:[^'\"]+from\s+)?['\"](\.[^'\"]+)['\"]",t):
        q=resolve(f,m.group(1))
        if q and str(q).startswith(str(FE)): imps.append(str(q.relative_to(FE)))
    eps=set()
    for m in re.finditer(r"\$\{API_URL\}/([A-Za-z0-9_\-/]+)",t):
        ep=m.group(1)
        if ep.startswith(("storage","uploads")): continue
        eps.add("/"+ep.rstrip("/"))
    for m in re.finditer(r"(?:axios|API)\.(get|post|put|delete)\(\s*['\"`]([^'\"`]+)",t):
        eps.add(m.group(2))
    fe[rel]=dict(imports=imps,endpoints=sorted(eps),loc=t.count("\n")+1)
json.dump(dict(controllers=ctrls,models=models,frontend=fe),open("code.json","w"),indent=1)
print("controllers",len(ctrls),"models",len(models),"frontend files",len(fe))
for k,v in ctrls.items(): print(k.ljust(26),v["ns"].split("\\")[-1].ljust(6),v["models"],v["tables"])
