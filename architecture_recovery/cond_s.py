import json, re, collections
comps=json.load(open("components.json"))
def norm(tok):
    t=re.sub(r"\d+","",tok.lower())
    if t.endswith("ies") and len(t)>4: t=t[:-3]+"y"
    elif t.endswith("s") and not t.endswith("ss") and len(t)>3: t=t[:-1]
    return t
def path_stem(p):
    segs=[s for s in p.strip("/").split("/") if s and not s.startswith("{")]
    if segs and segs[0]=="admin" and len(segs)>1: segs=segs[1:]
    if not segs: return None
    first=re.split(r"[-_]",segs[0])[0]
    return norm(first) if first else None
def camel_first(name):
    toks=re.findall(r"[A-Z][a-z]*\d*|[a-z]+|\d+",name)
    return norm(toks[0]) if toks else norm(name)
group={}
ctrl_group={}
# Rule 1: controllers by path stem (most frequent; ties alphabetical), else class-name stem
for c in comps:
    if c["type"]!="controller": continue
    stems=[path_stem(p) for p in c["route_paths"] if path_stem(p)]
    if c["routed"] and stems:
        cnt=collections.Counter(stems); best=sorted(cnt.items(),key=lambda x:(-x[1],x[0]))[0][0]
    else: best=camel_first(c["declared_class"].replace("Controller",""))
    ctrl_group[c["id"]]=best; group[c["id"]]=best
# Rule 2: model joins the controller that uses it (class or table), else own first CamelCase token
for c in comps:
    if c["type"]!="model": continue
    owners=[k for k in comps if k["type"]=="controller" and (c["declared_class"] in k["models_used"] or (c["table"] and c["table"] in k["tables_used"]))]
    owners=sorted(owners,key=lambda k:(not k["routed"],k["id"]))
    group[c["id"]]=ctrl_group[owners[0]["id"]] if owners else camel_first(c["declared_class"])
# Rule 5: page joins most frequent stem among its endpoints' paths; ties alphabetical; none -> unresolved
for c in comps:
    if c["type"]!="page": continue
    stems=[path_stem(e) for e in c["endpoints"] if path_stem(e)]
    if stems:
        cnt=collections.Counter(stems); group[c["id"]]=sorted(cnt.items(),key=lambda x:(-x[1],x[0]))[0][0]
    else: group[c["id"]]="UNRESOLVED"
json.dump(group,open("pred_S.json","w"),indent=1)
cl=collections.defaultdict(list)
for k,v in group.items(): cl[v].append(k)
print(len(cl),"clusters")
for k,v in sorted(cl.items()): print(k.ljust(14),len(v),[x.split(":")[1].replace("Controller","").replace(".php","") for x in v][:8])
