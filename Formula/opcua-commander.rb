class OpcuaCommander < Formula
  desc "Terminal client to explore, monitor and control OPC UA servers"
  homepage "https://github.com/node-opcua/opcua-commander"
  url "https://registry.npmjs.org/opcua-commander/-/opcua-commander-1.5.0.tgz"
  sha256 "a06fba598407ce733867472e581efbba1b1d84eed2aa3e5403741c9427f85fd9"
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
