# Runs the whole experiment from the repo root layout:
#   <repo>/backend   (Laravel)   <repo>/frontend (React)   <repo>/architecture_recovery (this folder)
import subprocess, sys, os
os.chdir(os.path.dirname(os.path.abspath(__file__)))
for step in ["extract.py","extract2.py","build_components.py","make_reference.py","cond_s.py","make_pkg.py","llm_run1.py","score.py"]:
    print("\n>>>",step); r=subprocess.run([sys.executable,step])
    if r.returncode: sys.exit(r.returncode)
