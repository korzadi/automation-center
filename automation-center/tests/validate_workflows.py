import glob,json,sys
bad=[]
files=glob.glob("workflows/**/*.json",recursive=True)
for f in files:
    d=json.load(open(f)); names=[n["name"] for n in d["nodes"]]
    if len(names)!=len(set(names)): bad.append(f+": nombres repetidos")
    for src,c in d["connections"].items():
        targets=[t["node"] for out in c["main"] for t in out]
        bad+=[f"{f}: conexion rota {x}" for x in [src,*targets] if x not in names]
    if any("credentials" in n for n in d["nodes"]): bad.append(f+": contiene credenciales")
print(f"{len(files)} workflows, {len(bad)} problemas",*bad,sep="\n")
sys.exit(bool(bad) or not files)
