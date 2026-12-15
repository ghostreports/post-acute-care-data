# Nursing Home, Home Health and Hospice Data by Ghost Reports

Facility-level data on every Medicare-certified US nursing home, home health agency and hospice from CMS Provider Data Catalog files: star ratings, inspection citations, fines, staffing, quality measures and Medicare spending. Hosted JSON API and remote MCP server.

- Website: https://care.ghostreports.com
- API docs: https://care.ghostreports.com/api
- Remote MCP server (Streamable HTTP, stateless): `https://care.ghostreports.com/mcp`
- **Free tier:** every provider, state, city and ranking page is free; 5 API or MCP lookups a day per network address, no key or sign-up.

## What the data covers

- **Nursing homes:** overall, health inspection, staffing and quality star ratings, inspection citations, fines and payment denials, staffing hours, quality measures.
- **Home health agencies:** quality of patient care star rating, patient survey results, care measures.
- **Hospices:** quality measures, CAHPS hospice survey results, Medicare spending.
- **Places:** state, city and ranking pages built from the same CMS files.
- **Provenance:** every API response names its CMS source file, file date and SHA-256 hash.

Source: Centers for Medicare & Medicaid Services (CMS) Provider Data Catalog. Not endorsed by CMS or HHS. CMS figures cover limited past periods and may not reflect a provider's current status. Not medical, legal or financial advice.

## REST API

| Endpoint | Returns |
| --- | --- |
| `GET /api/v1` | Service info and counts (not metered) |
| `GET /api/v1/search?q=` | Search providers by name, city or CCN |
| `GET /api/v1/provider/{type}/{ccn}` | Full record for one provider (type: nursing-home, home-health, hospice) |
| `GET /api/v1/city/{state}/{city}` | All providers in a city |
| `GET /api/v1/state/{state}` | State counts and averages vs national (not metered) |
| `GET /api/v1/sources` | CMS source files, dates and SHA-256 hashes (not metered) |

```bash
curl -s "https://care.ghostreports.com/api/v1/search?q=fort%20wayne"
```

Paid plans are listed at https://care.ghostreports.com/pricing.

Free sample CSV:
- https://care.ghostreports.com/samples/postacute-providers-sample.csv

## MCP server

Endpoint: `https://care.ghostreports.com/mcp` (Streamable HTTP, stateless). Same free allowance and keys as the REST API.

| Tool | What it does |
| --- | --- |
| `search_providers` | Find nursing homes, home health agencies and hospices by name, city or 6-character CMS Certification Number (CCN); optional state and type |
| `get_provider` | Full CMS facility-level record for one provider: star ratings, citations, penalties, staffing, quality measures, survey results, Medicare spending, source files and hashes |
| `list_city` | Every nursing home, home health agency and hospice in a US city with star rating and size |
| `state_summary` | Counts and averages for a state's providers, with national averages |

### Cursor

Add to `~/.cursor/mcp.json` or `.cursor/mcp.json`. See [`mcp-config/cursor.mcp.json`](mcp-config/cursor.mcp.json).

```json
{
  "mcpServers": {
    "post-acute-care-data": {
      "url": "https://care.ghostreports.com/mcp"
    }
  }
}
```

### Claude

In Claude, add a custom connector under **Customize > Connectors** with the URL `https://care.ghostreports.com/mcp`.

### Gemini CLI

This repository is a Gemini CLI extension: [`gemini-extension.json`](gemini-extension.json) points Gemini CLI at the remote MCP server.

```bash
gemini extensions install https://github.com/ghostreports/post-acute-care-data
```

### curl

```bash
curl -sS https://care.ghostreports.com/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc": "2.0", "id": 1, "method": "tools/call", "params": {"name": "search_providers", "arguments": {"query": "fort wayne"}}}'
```

## Examples

- [`examples/quickstart.sh`](examples/quickstart.sh): free REST calls with curl
- [`examples/mcp-tools.sh`](examples/mcp-tools.sh): MCP initialize, tools/list and a tool call with curl

## Links

- Home: https://care.ghostreports.com/?utm_source=gh-repos-1215
- API docs: https://care.ghostreports.com/api
- State pages: https://care.ghostreports.com/states
- Rankings: https://care.ghostreports.com/rankings
- Nursing homes: https://care.ghostreports.com/nursing-homes
- Home health: https://care.ghostreports.com/home-health
- Hospices: https://care.ghostreports.com/hospices
- Methodology: https://care.ghostreports.com/methodology
- Sources: https://care.ghostreports.com/sources
- Pricing: https://care.ghostreports.com/pricing
- OpenAPI: https://care.ghostreports.com/openapi.json
- llms.txt: https://care.ghostreports.com/llms.txt
- Terms: https://care.ghostreports.com/terms
- Privacy: https://care.ghostreports.com/privacy
- Contact: hello@ghostreports.com
- Sister products: [Ghost Reports](https://github.com/ghostreports/ghost-reports), [Drug Patent Expiration Tracker](https://github.com/ghostreports/drug-patent-cliffs), [free sample datasets](https://github.com/ghostreports/ghost-reports-datasets)

## License

The examples and config files in this repository are MIT licensed; see [LICENSE](LICENSE). This repository does not contain the service source code or the datasets. Use of the service and data is governed by the [Terms](https://care.ghostreports.com/terms).
