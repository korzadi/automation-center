"""Uso: DATABASE_URL=... python3 tests/test_sql.py (base VACÍA y desechable)."""
import glob,json,os,subprocess,sys
def psql(s): return subprocess.run(["psql",os.environ["DATABASE_URL"],"-v","ON_ERROR_STOP=1","-q"],input=s,text=True,capture_output=True)
for f in sorted(glob.glob("database/migrations/*.sql")):
    r=psql(open(f).read()); assert r.returncode==0,(f,r.stderr)
bad=n=0
for f in glob.glob("workflows/**/*.json",recursive=True):
    for node in json.load(open(f))["nodes"]:
        q=node["parameters"].get("query")
        if not q: continue
        for i,stmt in enumerate(x for x in q.split(";") if x.strip()):
            n+=1; r=psql(f"PREPARE q{i} AS {stmt};")
            if r.returncode: bad+=1; print(f,node["name"],r.stderr)
print(f"{n} sentencias SQL, {bad} con error"); sys.exit(bool(bad))
