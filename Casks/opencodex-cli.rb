cask "opencodex-cli" do
  arch arm: "arm64", intel: "x64"

  version "2.100.16"
  sha256 arm64_linux:  "44fe2e802c657d86cc8cdcab8cdcdc5a8e77bf79c93d8cdb47c1d1932898a803",
         x86_64_linux: "573929ca52f453521cb3b5d3fe35b8073782bdfa879da55d8d0e303c0c0b20b9"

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
