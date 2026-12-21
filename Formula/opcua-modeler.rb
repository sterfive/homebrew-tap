class OpcuaModeler < Formula
  desc "YAML-driven authoring OPC UA information model tools suite"
  homepage "https://www.sterfive.com/product/opcua-modeler"
  url "https://deploy.sterfive.com/downloads/opcua-modeler/opcua-modeler-v2.33.1.tar.gz"
  sha256 "b27a196b80b528041530d88b4ac4f345235e9d81522c16d68d028b879b112591"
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
