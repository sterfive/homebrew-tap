class OpcuaToolbox < Formula
  desc "swiss army knife for OPCUA"
  homepage "https://www.sterfive.com/product/opcua-toolbox"
  url "https://deploy.sterfive.com/downloads/opcua-toolbox/opcua-toolbox-v2.23.1.tar.gz"
  sha256 "6389de8f9db77c858a8d2d11774c7939b971da011fb8acb592cd507ad6cba0a5"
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
