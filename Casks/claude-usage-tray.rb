cask "claude-usage-tray" do
  version "1.0.14"
  # MacOS ARM64 builds
  on_arm do
    sha256 "bfeff02113115700790b9a2b2cb71100196518814fa22206d7a6a402e1cfb914"
    url "https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.14/claude-usage-tray_1.0.14_darwin_arm64_app.zip"
  end
  # MacOS Intel builds
  on_intel do
    sha256 "18a40a0e338372904d8dfb6a4924f4e37e029ef34bf8b0c4c65503d47622f825"
    url "https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.14/claude-usage-tray_1.0.14_darwin_amd64_app.zip"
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
# TAPGEN_CACHE: {"tag":"v1.0.14","repository":"patrickdappollonio/claude-usage-tray","cached_at":"2026-12-29T22:09:20.948206052-05:00","assets":[{"id":968910319,"filename":"claude-usage-tray_1.0.14_darwin_amd64_app.zip","url":"https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.14/claude-usage-tray_1.0.14_darwin_amd64_app.zip","sha256":"18a40a0e338372904d8dfb6a4924f4e37e029ef34bf8b0c4c65503d47622f825"},{"id":968910312,"filename":"claude-usage-tray_1.0.14_darwin_arm64_app.zip","url":"https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.14/claude-usage-tray_1.0.14_darwin_arm64_app.zip","sha256":"bfeff02113115700790b9a2b2cb71100196518814fa22206d7a6a402e1cfb914"}]}
