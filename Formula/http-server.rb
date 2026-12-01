class HttpServer < Formula
  desc "A small application with no dependencies to expose a local folder as an HTTP server. It includes a file explorer and a Markdown renderer."
  homepage "https://www.httpserver.app"
  version "2.10.3"
  license "MIT"
  #
  # MacOS builds
  #
  on_macos do
    # MacOS ARM64 builds
    if Hardware::CPU.arm?
      sha256 "2d34078c80c7f9dcc269ba6c42b93c83669248f298e63e2e7c6ed58b23830613"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.10.3/http-server_darwin_arm64.tar.gz"
    end
    # MacOS Intel builds
    if Hardware::CPU.intel?
      sha256 "c7a6c5636bb053d3359b4eb8015b9724e38ea368de2a39932179bb8fd82f26fc"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.10.3/http-server_darwin_x86_64.tar.gz"
    end
  end
  #
  # Linux builds
  #
  on_linux do
    # Linux Intel 64bit builds
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      sha256 "745a200dfcc40edd887d58799861532e89b22d69dac810d7f14c4691b1aa243b"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.10.3/http-server_linux_x86_64.tar.gz"
    end
    # Linux ARM64 builds
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      sha256 "40bdc185d11025bd6a8b521cea77a0fbd5f944fea5168f6fe4978961f6e1bdee"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.10.3/http-server_linux_arm64.tar.gz"
    end
    # Linux ARM (non-64) builds
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      sha256 "01ea748c5cf206463fec37be63d39886cc27f30226e84b938d26b93d1e2e2013"
      url "https://github.com/patrickdappollonio/http-server/releases/download/v2.10.3/http-server_linux_arm.tar.gz"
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
# TAPGEN_CACHE: {"tag":"v2.10.3","repository":"patrickdappollonio/http-server","cached_at":"2026-12-01T01:31:22.006539218-05:00","assets":[{"id":815521933,"filename":"http-server_darwin_arm64.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.10.3/http-server_darwin_arm64.tar.gz","sha256":"2d34078c80c7f9dcc269ba6c42b93c83669248f298e63e2e7c6ed58b23830613"},{"id":815521921,"filename":"http-server_darwin_x86_64.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.10.3/http-server_darwin_x86_64.tar.gz","sha256":"c7a6c5636bb053d3359b4eb8015b9724e38ea368de2a39932179bb8fd82f26fc"},{"id":815521932,"filename":"http-server_linux_arm.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.10.3/http-server_linux_arm.tar.gz","sha256":"01ea748c5cf206463fec37be63d39886cc27f30226e84b938d26b93d1e2e2013"},{"id":815522003,"filename":"http-server_linux_arm64.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.10.3/http-server_linux_arm64.tar.gz","sha256":"40bdc185d11025bd6a8b521cea77a0fbd5f944fea5168f6fe4978961f6e1bdee"},{"id":815522013,"filename":"http-server_linux_x86_64.tar.gz","url":"https://github.com/patrickdappollonio/http-server/releases/download/v2.10.3/http-server_linux_x86_64.tar.gz","sha256":"745a200dfcc40edd887d58799861532e89b22d69dac810d7f14c4691b1aa243b"}]}
