class Yomi < Formula
  desc "Open-source personal LINE MCP server for AI agents"
  homepage "https://github.com/RikaiDev/yomi"
  url "https://registry.npmjs.org/@rikaidev/yomi/-/yomi-0.7.23.tgz"
  sha256 "949053ce80e7e2793ccaa5bdab87775f7a6300c6c2ce37d8ee56e5206aaf0a85"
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