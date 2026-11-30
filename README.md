# homebrew-mcp

Homebrew formulas for Wolfe-Jam's vendor-neutral tools for AI agents: MCP servers and registries, and AGENTS.md.

```bash
brew install wolfe-jam/mcp/mcp-server-card-check
```

| Formula | What it does | Install |
|---|---|---|
| `mcp-server-card-check` | Checks an MCP Server Card (SEP-2127) and AI Catalog discovery against the spec, rule by rule | `brew install wolfe-jam/mcp/mcp-server-card-check` |
| `rust-mcp-preflight` | Checks an MCP Registry listing (`server.json`) before you publish it | `brew install wolfe-jam/mcp/rust-mcp-preflight` |
| `agents-md-facts` | Authors a minimal AGENTS.md from your repo's facts, never guessed | `brew install wolfe-jam/mcp/agents-md-facts` |

`mcp-server-card-check` and `agents-md-facts` install the package's own npm release, with Node 22 as a dependency. `rust-mcp-preflight` installs the ready-built binary from its GitHub release (macOS on Apple silicon and Intel, Linux on x86_64). Nothing compiles. Each package's README has the usage: [mcp-server-card-check](https://github.com/Wolfe-Jam/mcp-server-card-check) · [rust-mcp-preflight](https://github.com/Wolfe-Jam/rust-mcp-preflight) · [agents-md-facts](https://github.com/Wolfe-Jam/agents-md-facts).

## Updating a formula

A release updates its formula on its own: the package's repo starts this tap's **Update Formula** workflow. For an npm package, the workflow waits until npm serves the tarball and checks it against npm's own integrity hash; for a binary, the release's files are downloaded and hashed. Then it commits the new version and SHA-256.

To run it by hand: Actions → Update Formula → Run workflow, with the formula name and the version (plus the npm package name, or the three SHA-256s for a binary).

MIT.
