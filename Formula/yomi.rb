class Yomi < Formula
  desc "Open-source personal LINE MCP server for AI agents"
  homepage "https://github.com/RikaiDev/yomi"
  url "https://registry.npmjs.org/@rikaidev/yomi/-/yomi-0.7.20.tgz"
  sha256 "a8a0f1604b38c60963c0e7557e1aa158f99eaa0eb632d883ef4b827b1b08785b"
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