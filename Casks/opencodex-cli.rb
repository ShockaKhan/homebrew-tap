cask "opencodex-cli" do
  arch arm: "arm64", intel: "x64"

  version "2.100.13"
  sha256 arm64_linux:  "c57254aa85f4e27edf659c1983d0642eee34e9cfb905be5ba0b14426a69173b7",
         x86_64_linux: "30ba564fec9d69689bcd9358849c83a4501e3b7929002055eed3dea4cf21d74f"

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
