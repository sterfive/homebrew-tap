# Sterfive Homebrew tap

```bash
brew install sterfive/tap/opcua-commander                # OPC UA terminal client (free, MIT)
brew install sterfive/tap/opcua-modeler                  # OPC UA Modeler CLI
brew install sterfive/tap/node-opcua-modeler-mcp-server  # OPC UA Modeler MCP server
```

Works on macOS and Linux. Node.js is installed as a dependency.

- [`opcua-commander`](https://github.com/node-opcua/opcua-commander) is MIT open source, built from its npm package.
  Bump it with `brew bump-formula-pr --version <x.y.z> sterfive/tap/opcua-commander`.
- `opcua-modeler` is commercial software that starts in 30-day trial mode.
  Its formula is generated and pushed by the CLI release pipeline; do not edit it by hand.
- `node-opcua-modeler-mcp-server` is Apache-2.0, built from its npm package.
  Bump it with `brew bump-formula-pr --version <x.y.z> sterfive/tap/node-opcua-modeler-mcp-server`.

Docs: https://opcua-modeler.doc.sterfive.com
