import json,re,pathlib
BE=pathlib.Path(__file__).resolve().parent.parent/"backend"; FE=pathlib.Path(__file__).resolve().parent.parent/"frontend"
comps=json.load(open("components.json")); C=json.load(open("code.json"))
out=[]
def clean(s): return re.sub(r"\s+"," ",s).strip()[:110]
for c in comps:
    L=[f"## {c['id']}"]
    if c["type"]=="controller":
        t=(BE/c["file"]).read_text(errors="ignore")
        L.append(f"file={c['file']} declared_class={c['declared_class']} loc={c['loc']}"+("" if c["autoload_ok"] else "  [class name differs from file name]"))
        L.append("routes: "+(", ".join(c["route_paths"][:8])+(" ..." if len(c["route_paths"])>8 else "") if c["route_paths"] else "none (no route dispatches here)")+f" ({c['route_count']} registrations)")
        L.append("methods: "+", ".join(c["methods"]))
        if c["models_used"]: L.append("models: "+", ".join(c["models_used"]))
        if c["tables_used"]: L.append("tables (query builder): "+", ".join(c["tables_used"]))
        cm=[clean(x.strip(" /*")) for x in re.findall(r"^\s*(?://|\*)\s*(.+)$",t,re.M) if len(x.strip(" /*"))>3 and not x.strip().startswith("@")][:4]
        if cm: L.append("comments: "+" | ".join(cm))
        ms=re.findall(r"'message'\s*=>\s*'([^']{5,80})'",t)[:2]
        if ms: L.append("messages: "+" | ".join(ms))
        if "Mail::" in t: L.append("sends email (Mail facade)")
        if "Storage" in t: L.append("uses file storage")
        if re.search(r"\$table\b",t) and c["declared_class"]=="AdminController": L.append("table name taken from request path ($table)")
    elif c["type"]=="model":
        L.append(f"file={c['file']} table={c['table']} fields: "+", ".join(c["fillable"][:10]))
    else:
        L.append(f"file={c['file']} loc={c['loc']}")
        L.append("api endpoints used (incl. imported child components): "+", ".join(c["endpoints"]))
        L.append("backend controllers reached: "+", ".join(c["endpoint_controllers"]))
        if c["endpoints"]==[] : L.append("no API call found")
    out.append("\n".join(L))
pk="\n\n".join(out)
open("evidence_package.md","w").write(pk)
print(len(pk),"chars,",len(pk.split()),"words")
