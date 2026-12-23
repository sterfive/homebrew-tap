class OpcuaCommander < Formula
  desc "Terminal client to explore, monitor and control OPC UA servers"
  homepage "https://github.com/node-opcua/opcua-commander"
  url "https://registry.npmjs.org/opcua-commander/-/opcua-commander-1.4.1.tgz"
  sha256 "daf1dc3a9da3ac6f8e337e22c38ac7e7e099322749a50ac08b8e80e92a62fa72"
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
