class Yomi < Formula
  desc "Open-source personal LINE MCP server for AI agents"
  homepage "https://github.com/RikaiDev/yomi"
  url "https://registry.npmjs.org/@rikaidev/yomi/-/yomi-0.7.35.tgz"
  sha256 "6d5da42b2dad1ded876a26ec86d0ab9a95d247d4ad695350c541051415e40043"
  license "MIT"

  def install
    # PRIVACY.md is read at startup by the MCP policy loader (dist/mcp/policy.js)
    # — without it the daemon fails with ENOENT before the server starts.
    libexec.install "dist", "run.mjs", "package.json", "PRIVACY.md"
    (bin/"yomi").write <<~EOS
      #!/bin/bash
      exec bun "#{libexec}/run.mjs" "$@"
    EOS
  end

  test do
    system bin/"yomi", "version"
  end
end