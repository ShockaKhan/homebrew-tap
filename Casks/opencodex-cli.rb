cask "opencodex-cli" do
  arch arm: "arm64", intel: "x64"

  version "2.100.11"
  sha256 arm64_linux:  "80a35054ed5249830e1b163aaa3e763e8aee034312ac213a743d486e39f3a32e",
         x86_64_linux: "5316c7143d9be5cc1c8119146b2d3a2a25f33f7ebbf97998dece164bacaa6923"

  url "https://github.com/lidge-jun/opencodex/releases/download/v#{version}/ocx-#{version}-bun-linux-#{arch}.tar.gz"
  name "OpenCodex CLI"
  desc "Provider proxy for Codex, Claude Code, and other coding clients"
  homepage "https://github.com/lidge-jun/opencodex"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "opencodex"
  depends_on linux: :any

  # The compiled runtime resolves its dashboard and native addons beside the real executable.
  binary "ocx"
  binary "ocx", target: "opencodex"

  caveats do
    <<~EOS
      Run ocx start to start the proxy, or ocx service to install its background service.
      Open the dashboard at http://localhost:10100.
    EOS
  end
end
