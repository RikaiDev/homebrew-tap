class Yomi < Formula
  desc "Open-source personal LINE MCP server for AI agents"
  homepage "https://github.com/RikaiDev/yomi"
  url "https://registry.npmjs.org/@rikaidev/yomi/-/yomi-0.7.7.tgz"
  sha256 "7ebb97f12062be963959edca49e50389e95700b47b13a2adf61aeb0d32076b42"
  license "MIT"

  def install
    libexec.install "dist", "run.mjs", "package.json"
    (bin/"yomi").write <<~EOS
      #!/bin/bash
      exec bun "#{libexec}/run.mjs" "$@"
    EOS
  end

  test do
    system bin/"yomi", "version"
  end
end