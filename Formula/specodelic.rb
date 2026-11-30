# typed: false
# frozen_string_literal: true

class Specodelic < Formula
  desc "Markdown specification format (Intent / Constraints / Model / Properties) and the spk CLI"
  homepage "https://github.com/charly-vibes/specodelic"
  version "0.15.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/specodelic/releases/download/v0.15.0/specodelic_0.15.0_darwin_arm64.tar.gz"
      sha256 "20c3810ae823eaf45f5554d03518d6a7fb098791f6d68bcaa573f9966ac3b9c0"
    end
    on_intel do
      url "https://github.com/charly-vibes/specodelic/releases/download/v0.15.0/specodelic_0.15.0_darwin_amd64.tar.gz"
      sha256 "b58661f5f468c2e2075df698b6b42b78f1ee651a82c132fdf4050c66570577d9"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/specodelic/releases/download/v0.15.0/specodelic_0.15.0_linux_arm64.tar.gz"
        sha256 "28385e29818c7e7dffda4cbd7fd280c9c56a21ed72b1dba5a9cdf06d6e1c951b"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/specodelic/releases/download/v0.15.0/specodelic_0.15.0_linux_amd64.tar.gz"
      sha256 "1adb63e778b16d492c9fedea57d9492c7040121814e7f55e72eca872284a6c12"
    end
  end

  def install
    bin.install "specodelic"
    bin.install "spk"
  end

  test do
    system "#{bin}/specodelic", "--version"
    system "#{bin}/spk", "--version"
  end
end
