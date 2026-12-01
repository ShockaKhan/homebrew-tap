cask "opencodex-cli" do
  arch arm: "arm64", intel: "x64"

  version "2.100.12"
  sha256 arm64_linux:  "a8cc9928893b6bc2e9578e1a077c81adc750bd43c7458e561d70ce35feb0e1eb",
         x86_64_linux: "818aed2b18198b789238fcc97fe34c0d295f816d8082fcfff9766526dbec849b"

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
