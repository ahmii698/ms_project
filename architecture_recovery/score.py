import json, collections, itertools, sys
import numpy as np
from scipy.optimize import linear_sum_assignment
from scipy.stats import binomtest
comps=json.load(open("components.json")); ref=json.load(open("reference.json"))
A=ref["assignments"]; mods=sorted(ref["modules"],key=lambda m:int(m[1:])); ids=[c["id"] for c in comps]
byid={c["id"]:c for c in comps}
def match(pred):
    cl=sorted(set(pred.values())-{"UNRESOLVED"}); M=np.zeros((len(cl),len(mods)),int)
    for i in ids:
        if pred[i]!="UNRESOLVED": M[cl.index(pred[i]),mods.index(A[i]["module"])]+=1
    r,c=linear_sum_assignment(-M)
    m={cl[a]:mods[b] for a,b in zip(r,c)}
    return {i:m.get(pred[i],None) for i in ids}, m, cl
def metrics(pred):
    lab,m,cl=match(pred)
    ok={i:lab[i]==A[i]["module"] for i in ids}
    acc=sum(ok.values())/len(ids)
    P=[];Rr=[];F=[]; per={}
    for mod in mods:
        tp=sum(1 for i in ids if lab[i]==mod and A[i]["module"]==mod)
        pp=sum(1 for i in ids if lab[i]==mod); rp=sum(1 for i in ids if A[i]["module"]==mod)
        p=tp/pp if pp else 0; r=tp/rp if rp else 0; f=2*p*r/(p+r) if p+r else 0
        P.append(p);Rr.append(r);F.append(f); per[mod]=(p,r,f,rp)
    amb=[i for i in ids if A[i]["ambiguous"]]
    bytype={t:sum(ok[i] for i in ids if byid[i]["type"]==t)/sum(1 for i in ids if byid[i]["type"]==t) for t in ("controller","model","page")}
    # dependency edges
    edges=[]
    ctrls=[c for c in comps if c["type"]=="controller"]
    for c in ctrls:
        for m_ in c["models_used"]: edges.append((c["id"],"model:"+m_+".php"))
        for t in c["tables_used"]:
            for mo in comps:
                if mo["type"]=="model" and mo.get("table")==t: edges.append((c["id"],mo["id"]))
    routed_by_name={}
    for c in ctrls:
        if c["routed"]: routed_by_name[c["declared_class"]]=c["id"]
    for p in comps:
        if p["type"]=="page":
            for cn in p["endpoint_controllers"]:
                if cn in routed_by_name: edges.append((p["id"],routed_by_name[cn]))
    edges=sorted(set(e for e in edges if e[0] in byid and e[1] in byid))
    agree=sum(1 for a,b in edges if (pred[a]==pred[b])==(A[a]["module"]==A[b]["module"]))
    cross_ref=[(a,b) for a,b in edges if A[a]["module"]!=A[b]["module"]]
    cross_found=sum(1 for a,b in cross_ref if pred[a]!=pred[b])
    return dict(acc=acc,macroP=np.mean(P),macroR=np.mean(Rr),macroF=np.mean(F),per=per,ok=ok,amb_acc=sum(ok[i] for i in amb)/len(amb),n_amb=len(amb),bytype=bytype,
                clusters=len(cl),matched=len(m),edges=len(edges),dep_agree=agree/len(edges),n_cross=len(cross_ref),cross_found=cross_found,mapping=m,wrong=[i for i in ids if not ok[i]],lab=lab)
if __name__=="__main__":
    S=metrics(json.load(open("pred_S.json"))); L=metrics(json.load(open("pred_LLM1.json")))
    for n,x in (("S",S),("S+LLM",L)):
        print(f"\n== {n}: clusters={x['clusters']} acc={x['acc']:.3f} macroP={x['macroP']:.3f} macroR={x['macroR']:.3f} macroF1={x['macroF']:.3f} amb_acc={x['amb_acc']:.3f}({x['n_amb']}) bytype={ {k:round(v,3) for k,v in x['bytype'].items()} }")
        print(f"   dependency: edges={x['edges']} intra/cross agreement={x['dep_agree']:.3f}; cross-module edges {x['n_cross']} found {x['cross_found']}")
        print("   wrong:",len(x['wrong']))
    b=sum(1 for i in ids if S['ok'][i] and not L['ok'][i]); c=sum(1 for i in ids if (not S['ok'][i]) and L['ok'][i])
    both=sum(1 for i in ids if S['ok'][i] and L['ok'][i]); neither=sum(1 for i in ids if not S['ok'][i] and not L['ok'][i])
    p=binomtest(min(b,c),b+c,0.5).pvalue if b+c else 1.0
    print(f"\nMcNemar: both right={both}, only S={b}, only S+LLM={c}, both wrong={neither}, exact p={p:.4f}")
    json.dump(dict(S={k:v for k,v in S.items() if k not in('ok','lab')},L={k:v for k,v in L.items() if k not in('ok','lab')},mcnemar=dict(both=both,only_S=b,only_L=c,neither=neither,p=p)),open("results.json","w"),indent=1,default=float)
    print("\nS wrong:",[i for i in S['wrong']][:60])
    print("\nLLM wrong:",L['wrong'])
