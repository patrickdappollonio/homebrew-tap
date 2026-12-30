class ClaudeUsageTray < Formula
  desc "A tiny tray app showing your Claude Code 5-hour and weekly usage, straight from the Claude CLI. This formula is for Linux only; on macOS, use the cask instead."
  homepage "https://github.com/patrickdappollonio/claude-usage-tray"
  version "1.0.14"
  license "MIT"
  #
  # Linux builds
  #
  on_linux do
    # Linux Intel 64bit builds
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      sha256 "a25fb24d3188c67e4b1ec2b097a77e907a9bdf0270ce0ac3dda7452e57bf33a5"
      url "https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.14/claude-usage-tray_1.0.14_linux_amd64.tar.gz"
    end
    # Linux ARM64 builds
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      sha256 "69227f8b48dd7258eecec1de0038fc0f2028477c887d5a1c1bc7902854c6a566"
      url "https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.14/claude-usage-tray_1.0.14_linux_arm64.tar.gz"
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
# TAPGEN_CACHE: {"tag":"v1.0.14","repository":"patrickdappollonio/claude-usage-tray","cached_at":"2026-12-29T22:09:20.376540779-05:00","assets":[{"id":968909254,"filename":"claude-usage-tray_1.0.14_linux_amd64.tar.gz","url":"https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.14/claude-usage-tray_1.0.14_linux_amd64.tar.gz","sha256":"a25fb24d3188c67e4b1ec2b097a77e907a9bdf0270ce0ac3dda7452e57bf33a5"},{"id":968909320,"filename":"claude-usage-tray_1.0.14_linux_arm64.tar.gz","url":"https://github.com/patrickdappollonio/claude-usage-tray/releases/download/v1.0.14/claude-usage-tray_1.0.14_linux_arm64.tar.gz","sha256":"69227f8b48dd7258eecec1de0038fc0f2028477c887d5a1c1bc7902854c6a566"}]}
