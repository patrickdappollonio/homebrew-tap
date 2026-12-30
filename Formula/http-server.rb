class HttpServer < Formula
  desc "A small application with no dependencies to expose a local folder as an HTTP server. It includes a file explorer and a Markdown renderer."
  homepage "https://www.httpserver.app"
  version "2.11.0"
  license "MIT"
  #
  # MacOS builds
  #
  on_macos do
    # MacOS ARM64 builds
    if Hardware::CPU.arm?
      sha256 "b143d0ddcf1b2167af2116546c80ac14daaa9ada43d842be2e7db1a82e72e84f"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.11.0/http-server_darwin_arm64.tar.gz"
    end
    # MacOS Intel builds
    if Hardware::CPU.intel?
      sha256 "a3d54878590fd19f27d6790d887f74221499216a3fae7a1e5a8b029675a8726f"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.11.0/http-server_darwin_x86_64.tar.gz"
    end
  end
  #
  # Linux builds
  #
  on_linux do
    # Linux Intel 64bit builds
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      sha256 "85732025db565ebe35201fd52b1460b565a1198cba7a15d3d97e52552ba5e82c"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.11.0/http-server_linux_x86_64.tar.gz"
    end
    # Linux ARM64 builds
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      sha256 "e76f7f99a0a1641d2a087c12e7cef7c42542d52a6a14d25996371ccb268e868e"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.11.0/http-server_linux_arm64.tar.gz"
    end
    # Linux ARM (non-64) builds
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      sha256 "b4f9763c5e9979140f4c3234acce9889515773f16df047cff98604cf5afb2712"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.11.0/http-server_linux_arm.tar.gz"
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
# TAPGEN_CACHE: {"tag":"v2.11.0","repository":"patrickdappollonio/http-server","cached_at":"2026-12-30T16:07:00.191707011-05:00","assets":[{"id":974041052,"filename":"http-server_darwin_arm64.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.11.0/http-server_darwin_arm64.tar.gz","sha256":"b143d0ddcf1b2167af2116546c80ac14daaa9ada43d842be2e7db1a82e72e84f"},{"id":974041043,"filename":"http-server_darwin_x86_64.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.11.0/http-server_darwin_x86_64.tar.gz","sha256":"a3d54878590fd19f27d6790d887f74221499216a3fae7a1e5a8b029675a8726f"},{"id":974040873,"filename":"http-server_linux_arm.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.11.0/http-server_linux_arm.tar.gz","sha256":"b4f9763c5e9979140f4c3234acce9889515773f16df047cff98604cf5afb2712"},{"id":974040864,"filename":"http-server_linux_arm64.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.11.0/http-server_linux_arm64.tar.gz","sha256":"e76f7f99a0a1641d2a087c12e7cef7c42542d52a6a14d25996371ccb268e868e"},{"id":974040886,"filename":"http-server_linux_x86_64.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.11.0/http-server_linux_x86_64.tar.gz","sha256":"85732025db565ebe35201fd52b1460b565a1198cba7a15d3d97e52552ba5e82c"}]}
