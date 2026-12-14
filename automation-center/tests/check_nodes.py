"""Uso: python3 tests/check_nodes.py ruta/a/n8n-nodes-base/dist/types/nodes.json
Comprueba tipo de nodo, versión y nombres de parámetros de primer nivel."""
import glob,json,sys
T={}
for t in json.load(open(sys.argv[1])):
    T.setdefault(t["name"].split(".")[-1],[]).append(t)
bad=n=0
for f in glob.glob("workflows/**/*.json",recursive=True):
    for node in json.load(open(f))["nodes"]:
        n+=1; v=node["typeVersion"]
        ds=[d for d in T.get(node["type"].split(".")[-1],[]) if v in (d["version"] if isinstance(d["version"],list) else [d["version"]])]
        if not ds: bad+=1; print(f,node["name"],"tipo/versión inexistente",v); continue
        known={p["name"] for d in ds for p in d["properties"]}
        extra=set(node["parameters"])-known
        if extra: bad+=1; print(f,node["name"],"parámetros desconocidos",extra)
print(f"{n} nodos, {bad} problemas"); sys.exit(bool(bad))
