cask "claude-desktop-linux" do
  arch arm: "arm64", intel: "amd64"

  version "19.39161.4"
  sha256 arm64_linux:  "fa8e899133d9e52571f5feb9e8982fa92151b600947d5c7e4ee49bb0b1d49cf5",
         x86_64_linux: "ddd61c133cdafbc7b025a6ef030efe71c2fc99fb78bab394f346dba8a4a686a5"

  url "https://downloads.claude.ai/claude-desktop/apt/stable/pool/main/c/claude-desktop/claude-desktop_#{version}_#{arch}.deb"
  name "Claude"
  desc "Anthropic's official desktop app for Claude (Linux beta)"
  homepage "https://code.claude.com/docs/en/desktop-linux"

  livecheck do
    url "https://downloads.claude.ai/claude-desktop/apt/stable/dists/stable/main/binary-#{arch}/Packages"
    regex(/^Version:\s*(\d+(?:\.\d+)+)$/i)
  end

  depends_on formula: "dpkg"
  depends_on linux: :any

  binary "usr/lib/claude-desktop/claude-desktop", target: "claude-desktop"
  artifact "usr/share/applications/com.anthropic.Claude.desktop",
           target: "#{Dir.home}/.local/share/applications/com.anthropic.Claude.desktop"
  artifact "usr/share/icons/hicolor/256x256/apps/claude-desktop.png",
           target: "#{Dir.home}/.local/share/icons/claude-desktop.png"

  preflight_steps do
    # Extract only the .deb data archive. Do not run maintainer scripts: they
    # register Anthropic's apt repo and write into privileged system paths.
    remove ["usr", "etc"], recursive: true
    run "{{HOMEBREW_PREFIX}}/opt/dpkg/bin/dpkg-deb",
        args: ["-x", "{{staged_path}}/claude-desktop_{{version}}_{{arch}}.deb", "{{staged_path}}"]
    remove "claude-desktop_{{version}}_{{arch}}.deb"

    inreplace "usr/share/applications/com.anthropic.Claude.desktop", /^Exec=claude-desktop /,
              "Exec={{HOMEBREW_PREFIX}}/bin/claude-desktop ", audit_result: false
    inreplace "usr/share/applications/com.anthropic.Claude.desktop", /^Icon=.*/,
              "Icon=claude-desktop", audit_result: false
  end

  zap trash: [
    "~/.cache/Claude",
    "~/.config/Claude",
    "~/.local/share/Claude",
  ]
end
