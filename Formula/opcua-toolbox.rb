class OpcuaToolbox < Formula
  desc "swiss army knife for OPCUA"
  homepage "https://www.sterfive.com/product/opcua-toolbox"
  url "https://deploy.sterfive.com/downloads/opcua-toolbox/opcua-toolbox-v2.24.0.tar.gz"
  sha256 "60969e6ea2350596ab02927ab52cb4b16a4c82ecc40bf460e10754ea6248bdf6"
  license :cannot_represent

  depends_on "node@24"

  def install
    libexec.install Dir["*"]
    (bin/"opcua-toolbox").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("node@24")}/node" "#{libexec}/node_modules/@sterfive/opcua-toolbox/opcua-toolbox.js" "$@"
    SH
    chmod 0555, bin/"opcua-toolbox"
  end

  def caveats
    <<~EOS
      This build starts in 30-day trial mode.
      Enter a license key in-app to activate commercial features, or email contact@sterfive.com for a Quote + PO.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opcua-toolbox --version")
  end
end
