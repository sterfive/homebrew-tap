class OpcuaCommander < Formula
  desc "Terminal client to explore, monitor and control OPC UA servers"
  homepage "https://github.com/node-opcua/opcua-commander"
  url "https://registry.npmjs.org/opcua-commander/-/opcua-commander-1.4.2.tgz"
  sha256 "7b107777808b9d88049c27d3d607929832fad15012570cfe4087058edc9f27c8"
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
