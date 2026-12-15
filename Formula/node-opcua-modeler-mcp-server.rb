class NodeOpcuaModelerMcpServer < Formula
  desc "MCP server exposing OPC UA companion spec types to AI agents"
  homepage "https://github.com/node-opcua/node-opcua-modeler-mcp-server"
  url "https://registry.npmjs.org/node-opcua-modeler-mcp-server/-/node-opcua-modeler-mcp-server-1.7.2.tgz"
  sha256 "4ce28bda7104fce05f17826ad781a6f91332d157586552e6a7f0dae028bc2b1d"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :npm
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  def caveats
    <<~EOS
      Register the stdio server with your MCP client, e.g. for Claude Code:
        claude mcp add opcua-modeler -- #{opt_bin}/node-opcua-modeler-mcp
      The type catalog works offline. Cloud tools need OPCUA_MODELER_API_KEY.
    EOS
  end

  test do
    request = '{"jsonrpc":"2.0","id":1,"method":"initialize","params":' \
              '{"protocolVersion":"2024-11-05","capabilities":{},' \
              '"clientInfo":{"name":"brew","version":"1"}}}'
    output = pipe_output(bin/"node-opcua-modeler-mcp", "#{request}\n", 0)
    assert_match "\"version\":\"#{version}\"", output
  end
end
