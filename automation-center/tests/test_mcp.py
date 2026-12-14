import importlib.util, os
s=importlib.util.spec_from_file_location("s","mcp-server/server.py"); m=importlib.util.module_from_spec(s); s.loader.exec_module(m)
os.environ["MCP_ROLE"]="reader"
for f in (lambda: m.set_active("abc",True), lambda: m.create_workflow({"name":"x","nodes":[],"connections":{},"settings":{}})):
    try: f(); raise SystemExit("FALLO: rol no respetado")
    except PermissionError: pass
try: m.export_workflow("../x"); raise SystemExit("FALLO: ID")
except ValueError: pass
print("MCP: permisos OK")
