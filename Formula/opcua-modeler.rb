class OpcuaModeler < Formula
  desc "YAML-driven authoring OPC UA information model tools suite"
  homepage "https://www.sterfive.com/product/opcua-modeler"
  url "https://deploy.sterfive.com/downloads/opcua-modeler/opcua-modeler-v2.32.3.tar.gz"
  sha256 "1d458450cdacef9fe348bbea73c788ac3dee4ae9199dadb5d30f487ef39f488a"
  license :cannot_represent

  depends_on "node@24"

  def install
    libexec.install Dir["*"]
    (bin/"opcua-modeler").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("node@24")}/node" "#{libexec}/node_modules/@sterfive/opcua-modeler/opcua-modeler.js" "$@"
    SH
    chmod 0555, bin/"opcua-modeler"
  end

  def caveats
    <<~EOS
      This build starts in 30-day trial mode.
      Enter a license key in-app to activate commercial features, or email contact@sterfive.com for a Quote + PO.
      Anonymous usage telemetry is enabled by default. Set STERFIVE_DISABLE_TELEMETRY=1 (or DO_NOT_TRACK=1) to opt out.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opcua-modeler --version")
  end
end
