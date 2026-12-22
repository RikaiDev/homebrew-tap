class Yomi < Formula
  desc "Open-source personal LINE MCP server for AI agents"
  homepage "https://github.com/RikaiDev/yomi"
  url "https://registry.npmjs.org/@rikaidev/yomi/-/yomi-0.7.26.tgz"
  sha256 "661c43d3653c8d4bfed9ae315b017a6898b7438e80169db9bc37ddf87ffcb1c6"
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