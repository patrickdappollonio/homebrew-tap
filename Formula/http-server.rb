class HttpServer < Formula
  desc "A small application with no dependencies to expose a local folder as an HTTP server. It includes a file explorer and a Markdown renderer."
  homepage "https://www.httpserver.app"
  version "2.10.2"
  license "MIT"
  #
  # MacOS builds
  #
  on_macos do
    # MacOS ARM64 builds
    if Hardware::CPU.arm?
      sha256 "a0982fc8d8d8b249e64563550155314324016faa94146818b56b3abc1d848af1"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.10.2/http-server_darwin_arm64.tar.gz"
    end
    # MacOS Intel builds
    if Hardware::CPU.intel?
      sha256 "8b126735fd3d05344e7f59854f51a4cf8dd3604690d33f6fdbfbbbf05276ec15"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.10.2/http-server_darwin_x86_64.tar.gz"
    end
  end
  #
  # Linux builds
  #
  on_linux do
    # Linux Intel 64bit builds
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      sha256 "04ca926e6b18e4a7f67f4f07b56f2a31efb6e188356c03fbff27340f8d25c374"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.10.2/http-server_linux_x86_64.tar.gz"
    end
    # Linux ARM64 builds
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      sha256 "f37cc03b207190abee1f4875dddbf04d03958789a311ffb130aff1b5e6c0f1f0"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.10.2/http-server_linux_arm64.tar.gz"
    end
    # Linux ARM (non-64) builds
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      sha256 "4c2a0ae785019bcacd4b3425666433468ad298588dc788126f03aff99d0d8f8b"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.10.2/http-server_linux_arm.tar.gz"
    end
  end

  def install
    bin.install "http-server"
  end
end

# The following cache data is used by tapgen to avoid re-downloading
# GitHub release assets when they haven't changed. This improves
# performance and reduces load on GitHub servers.
# ------------------------------------------------------------------
# TAPGEN_CACHE: {"tag":"v2.10.2","repository":"patrickdappollonio/http-server","cached_at":"2026-11-30T10:10:58.919413357-05:00","assets":[{"id":811670257,"filename":"http-server_darwin_arm64.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.10.2/http-server_darwin_arm64.tar.gz","sha256":"a0982fc8d8d8b249e64563550155314324016faa94146818b56b3abc1d848af1"},{"id":811670255,"filename":"http-server_darwin_x86_64.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.10.2/http-server_darwin_x86_64.tar.gz","sha256":"8b126735fd3d05344e7f59854f51a4cf8dd3604690d33f6fdbfbbbf05276ec15"},{"id":811670253,"filename":"http-server_linux_arm.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.10.2/http-server_linux_arm.tar.gz","sha256":"4c2a0ae785019bcacd4b3425666433468ad298588dc788126f03aff99d0d8f8b"},{"id":811670333,"filename":"http-server_linux_arm64.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.10.2/http-server_linux_arm64.tar.gz","sha256":"f37cc03b207190abee1f4875dddbf04d03958789a311ffb130aff1b5e6c0f1f0"},{"id":811670326,"filename":"http-server_linux_x86_64.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.10.2/http-server_linux_x86_64.tar.gz","sha256":"04ca926e6b18e4a7f67f4f07b56f2a31efb6e188356c03fbff27340f8d25c374"}]}
