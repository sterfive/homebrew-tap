class OpcuaCommander < Formula
  desc "Terminal client to explore, monitor and control OPC UA servers"
  homepage "https://github.com/node-opcua/opcua-commander"
  url "https://registry.npmjs.org/opcua-commander/-/opcua-commander-1.5.1.tgz"
  sha256 "dea7f4831b0192ecad9bf8c69da7577adca7d5fa4fc8e45c9a7922275adcffd3"
  license "MIT"

  livecheck do
    url :stable
    strategy :npm
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opcua-commander --version")
    assert_match "Usage:", shell_output("#{bin}/opcua-commander --help")
  end
end
