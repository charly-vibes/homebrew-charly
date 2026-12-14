# typed: false
# frozen_string_literal: true

class Turu < Formula
  desc "Deterministic knowledge workspace management for AI agents"
  homepage "https://github.com/charly-vibes/whisper"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/whisper/releases/download/v0.12.0/turu_{version}_darwin_arm64.tar.gz"
      sha256 "5c2bb6bc09a71d9d5b39ecd2a2598ee84dbc5a6784bcb5d1bbb19b38507e4295"
    end
    on_intel do
      url "https://github.com/charly-vibes/whisper/releases/download/v0.12.0/turu_{version}_darwin_amd64.tar.gz"
      sha256 "922667b9c4b42d0f203a53e8c52e5e846ad7bffb4fd07f115c0a7d9fac24a80c"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/whisper/releases/download/v0.12.0/turu_{version}_linux_arm64.tar.gz"
        sha256 "736a9c39bde93a8cd29f3e5438b93958814cd8159966d15f3df46cc407b9dc1d"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/whisper/releases/download/v0.12.0/turu_{version}_linux_amd64.tar.gz"
      sha256 "e37a4e20f3945c83411f789ed97b5b25f5b37220a8cc8fbf9d9e44c01baccaea"
    end
  end

  def install
    bin.install "turu"
    bin.install "turututu"
    bin.install "whisper"
  end

  test do
    system "#{bin}/turu", "--version"
  end
end
