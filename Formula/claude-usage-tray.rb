class ClaudeUsageTray < Formula
  desc "A tiny tray app showing your Claude Code 5-hour and weekly usage, straight from the Claude CLI. This formula is for Linux only; on macOS, use the cask instead."
  homepage "https://github.com/patrickdappollonio/claude-usage-tray"
  version "1.0.13"
  license "MIT"
  #
  # Linux builds
  #
  on_linux do
    # Linux Intel 64bit builds
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      sha256 "960be54ac3ececd3e96f743078a0dc0017cbb5cb2ef47b1de0d279e9df721b7e"
      url "https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.13/claude-usage-tray_1.0.13_linux_amd64.tar.gz"
    end
    # Linux ARM64 builds
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      sha256 "207fc111b18c019689b95aff312f8be137dbba139d37970b995ee4bc210f5b58"
      url "https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.13/claude-usage-tray_1.0.13_linux_arm64.tar.gz"
    end
  end

  def install
    bin.install "claude-usage-tray"
  end
end

# The following cache data is used by tapgen to avoid re-downloading
# GitHub release assets when they haven't changed. This improves
# performance and reduces load on GitHub servers.
# ------------------------------------------------------------------
# TAPGEN_CACHE: {"tag":"v1.0.13","repository":"patrickdappollonio/claude-usage-tray","cached_at":"2026-12-28T20:14:34.967248788-05:00","assets":[{"id":961942094,"filename":"claude-usage-tray_1.0.13_linux_amd64.tar.gz","url":"https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.13/claude-usage-tray_1.0.13_linux_amd64.tar.gz","sha256":"960be54ac3ececd3e96f743078a0dc0017cbb5cb2ef47b1de0d279e9df721b7e"},{"id":961944312,"filename":"claude-usage-tray_1.0.13_linux_arm64.tar.gz","url":"https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.13/claude-usage-tray_1.0.13_linux_arm64.tar.gz","sha256":"207fc111b18c019689b95aff312f8be137dbba139d37970b995ee4bc210f5b58"}]}
