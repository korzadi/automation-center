"""MCP (stdio) para n8n. Variables: N8N_URL, N8N_API_KEY, MCP_ROLE=reader|operator|admin."""
import json, os, sys, time
import httpx
from mcp.server.fastmcp import FastMCP

mcp = FastMCP("automation-center")
RANK = {"reader": 0, "operator": 1, "admin": 2}

def call(need, method, path, **kw):
    role = os.getenv("MCP_ROLE", "reader")
    allowed = RANK.get(role, -1) >= RANK[need]
    print(json.dumps({"ts": time.time(), "role": role, "method": method, "path": path, "allowed": allowed}), file=sys.stderr)
    if not allowed:
        raise PermissionError(f"Requiere rol {need}")
    r = httpx.request(method, os.environ["N8N_URL"].rstrip("/") + "/api/v1" + path,
                      headers={"X-N8N-API-KEY": os.environ["N8N_API_KEY"]}, timeout=30, **kw)
    r.raise_for_status()
    return r.json()

def wid(i: str) -> str:
    if not i.isalnum():
        raise ValueError("ID no válido")
    return i

@mcp.tool()
def list_workflows(cursor: str = ""):
    return call("reader", "GET", "/workflows", params={"cursor": cursor} if cursor else {})

@mcp.tool()
def export_workflow(workflow_id: str):
    return call("reader", "GET", f"/workflows/{wid(workflow_id)}")

@mcp.tool()
def list_executions(status: str = "error"):
    return call("reader", "GET", "/executions", params={"status": status, "limit": 20})

@mcp.tool()
def set_active(workflow_id: str, active: bool):
    return call("operator", "POST", f"/workflows/{wid(workflow_id)}/{'activate' if active else 'deactivate'}")

@mcp.tool()
def create_workflow(workflow: dict):
    body = {k: workflow[k] for k in ("name", "nodes", "connections", "settings")}
    return call("admin", "POST", "/workflows", json=body)

@mcp.tool()
def update_workflow(workflow_id: str, workflow: dict):
    body = {k: workflow[k] for k in ("name", "nodes", "connections", "settings")}
    return call("admin", "PUT", f"/workflows/{wid(workflow_id)}", json=body)

if __name__ == "__main__":
    mcp.run()
