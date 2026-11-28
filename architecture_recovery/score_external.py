# usage: python score_external.py my_run2.json
# JSON format: {"modules":[{"name":"...","members":["ctrl:Api/AboutHeaderController.php", ...]}, ...]}
import json,sys
from score import metrics, ids
d=json.load(open(sys.argv[1])); pred={}
for m in d["modules"]:
    for x in m["members"]: pred[x]=m["name"]
miss=[i for i in ids if i not in pred]
if miss: print("MISSING components (assign them first):",miss); sys.exit(1)
x=metrics(pred)
print(f"clusters={x['clusters']} accuracy={x['acc']:.3f} macroP={x['macroP']:.3f} macroR={x['macroR']:.3f} macroF1={x['macroF']:.3f} ambiguous_acc={x['amb_acc']:.3f} dep_agreement={x['dep_agree']:.3f}")
print("wrong:",x["wrong"])
