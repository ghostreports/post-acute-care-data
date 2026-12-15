#!/usr/bin/env bash
# Call the Nursing Home, Home Health and Hospice Data by Ghost Reports remote MCP server (Streamable HTTP, stateless) with curl.
set -euo pipefail
MCP="${MCP_URL:-https://care.ghostreports.com/mcp}"
H=(-H "Content-Type: application/json" -H "Accept: application/json, text/event-stream")

echo "== initialize"
curl -sS "$MCP" "${H[@]}" -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26","capabilities":{},"clientInfo":{"name":"curl","version":"1"}}}'

echo "== tools/list"
curl -sS "$MCP" "${H[@]}" -d '{"jsonrpc":"2.0","id":2,"method":"tools/list"}'

echo "== search_providers"
curl -sS "$MCP" "${H[@]}" -d '{"jsonrpc": "2.0", "id": 3, "method": "tools/call", "params": {"name": "search_providers", "arguments": {"query": "fort wayne"}}}'
