# typed: false
# frozen_string_literal: true

class Pretender < Formula
  desc "Structural code-quality checker for multiple languages"
  homepage "https://github.com/charly-vibes/pretender"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/pretender/releases/download/v0.14.0/pretender_0.14.0_darwin_arm64.tar.gz"
      sha256 "c8ec455e4a77171cf7575fd87c436a6ea9feb001d2811d3759a4951e81cfbca0"
    end
    on_intel do
      url "https://github.com/charly-vibes/pretender/releases/download/v0.14.0/pretender_0.14.0_darwin_amd64.tar.gz"
      sha256 "a3267ab12f786a18ba082a93638c2cd50e2ac0a50e7c5b93736e88fee2d9061a"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/pretender/releases/download/v0.14.0/pretender_0.14.0_linux_arm64.tar.gz"
        sha256 "66d00fa80009dde4ef3ad36a875f7d95c4c6695a16d81a44ee31283ed10d7c91"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/pretender/releases/download/v0.14.0/pretender_0.14.0_linux_amd64.tar.gz"
      sha256 "7f6413f1dfad6314c95bc2768b629db3e070f4dd494d1ad1d0992f2f1ab508c9"
    end
  end

  def install
    bin.install "pretender"
  end

  test do
    system "\#{bin}/pretender", "--version"
  end
end
