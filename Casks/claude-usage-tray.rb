cask "claude-usage-tray" do
  version "1.0.13"
  # MacOS ARM64 builds
  on_arm do
    sha256 "13b6bde357a1aa1d1b4dc49941eededd8c12a2c1466888eaa7cb9666aa4a12a3"
    url "https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.13/claude-usage-tray_1.0.13_darwin_arm64_app.zip"
  end
  # MacOS Intel builds
  on_intel do
    sha256 "e5b2cb94085d2ab400613ee256af9b89df17404b086acf763c0d0108fd0f902f"
    url "https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.13/claude-usage-tray_1.0.13_darwin_amd64_app.zip"
  end

  name "Claude Usage Tray"
  desc "A tiny menu bar app showing your Claude Code 5-hour and weekly usage, straight from the Claude CLI."
  homepage "https://github.com/patrickdappollonio/claude-usage-tray"

  app "Claude Usage Tray.app"
  binary "#{appdir}/Claude Usage Tray.app/Contents/MacOS/claude-usage-tray", target: "claude-usage-tray"
end

# The following cache data is used by tapgen to avoid re-downloading
# GitHub release assets when they haven't changed. This improves
# performance and reduces load on GitHub servers.
# ------------------------------------------------------------------
# TAPGEN_CACHE: {"tag":"v1.0.13","repository":"patrickdappollonio/claude-usage-tray","cached_at":"2026-12-28T20:14:35.620404995-05:00","assets":[{"id":961941551,"filename":"claude-usage-tray_1.0.13_darwin_amd64_app.zip","url":"https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.13/claude-usage-tray_1.0.13_darwin_amd64_app.zip","sha256":"e5b2cb94085d2ab400613ee256af9b89df17404b086acf763c0d0108fd0f902f"},{"id":961944787,"filename":"claude-usage-tray_1.0.13_darwin_arm64_app.zip","url":"https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.13/claude-usage-tray_1.0.13_darwin_arm64_app.zip","sha256":"13b6bde357a1aa1d1b4dc49941eededd8c12a2c1466888eaa7cb9666aa4a12a3"}]}
