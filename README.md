# homebrew-mcp

Homebrew formulas for Wolfe-Jam's vendor-neutral tools for the MCP ecosystem.

```bash
brew install wolfe-jam/mcp/mcp-server-card-check
```

| Formula | What it does | Install |
|---|---|---|
| `mcp-server-card-check` | Checks an MCP Server Card (SEP-2127) and AI Catalog discovery against the spec, rule by rule | `brew install wolfe-jam/mcp/mcp-server-card-check` |

Each formula installs the package's own npm release; Node 22 comes with it as a dependency. The package's README has the usage: [mcp-server-card-check](https://github.com/Wolfe-Jam/mcp-server-card-check).

## Updating a formula

Run the **Update Formula** workflow (Actions → Update Formula → Run workflow) with the formula name, the new version and the npm package name. It waits until npm serves the tarball, checks it against npm's own integrity hash, then commits the new URL and SHA-256.

MIT.
