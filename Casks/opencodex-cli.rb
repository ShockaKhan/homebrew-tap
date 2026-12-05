cask "opencodex-cli" do
  arch arm: "arm64", intel: "x64"

  version "2.100.15"
  sha256 arm64_linux:  "d04f451d518a13f5d635f312261ef3c4da439a2e1a5cf1b3794c5c18a6c9c4b1",
         x86_64_linux: "60f0e8ae1b37ec7f810dad4fbd3dfcc7e8a4d6f6aa7ce541f1824003fbf47f40"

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
