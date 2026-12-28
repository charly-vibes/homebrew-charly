# typed: false
# frozen_string_literal: true

class Pretender < Formula
  desc "Structural code-quality checker for multiple languages"
  homepage "https://github.com/charly-vibes/pretender"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/pretender/releases/download/v0.15.0/pretender_0.15.0_darwin_arm64.tar.gz"
      sha256 "26807bd1083ae278b9268a5ebcec57bb7ef753d6dd3dbd8a92c3340269b44f19"
    end
    on_intel do
      url "https://github.com/charly-vibes/pretender/releases/download/v0.15.0/pretender_0.15.0_darwin_amd64.tar.gz"
      sha256 "de98d934ecc4054549ccb7a3319f0f9f49d26b59afd675bb5fa69a91475dcc27"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/pretender/releases/download/v0.15.0/pretender_0.15.0_linux_arm64.tar.gz"
        sha256 "e0b86172a34e15b7d0736b11a7158c3933e93384ab11a173463a1b9a31ea88fe"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/pretender/releases/download/v0.15.0/pretender_0.15.0_linux_amd64.tar.gz"
      sha256 "3a435bcf4db61168c41956bd1a99d1d1bdb7365e5050ed104d604e90163e193f"
    end
  end

  def install
    bin.install "pretender"
  end

  test do
    system "\#{bin}/pretender", "--version"
  end
end
