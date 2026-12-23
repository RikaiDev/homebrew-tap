class Yomi < Formula
  desc "Open-source personal LINE MCP server for AI agents"
  homepage "https://github.com/RikaiDev/yomi"
  url "https://registry.npmjs.org/@rikaidev/yomi/-/yomi-0.7.30.tgz"
  sha256 "4ef0e6db65a49dee01e620d1fd7e086968f13064e4bd392d96b55cf900ea7f53"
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