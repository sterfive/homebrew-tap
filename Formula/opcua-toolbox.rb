class OpcuaToolbox < Formula
  desc "swiss army knife for OPCUA"
  homepage "https://www.sterfive.com/product/opcua-toolbox"
  url "https://deploy.sterfive.com/downloads/opcua-toolbox/opcua-toolbox-v2.26.0.tar.gz"
  sha256 "3f03943865e1f2a3e723a50739c32e400050bf7cad53f86e9587d5475f305540"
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
