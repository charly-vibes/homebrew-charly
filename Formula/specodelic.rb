# typed: false
# frozen_string_literal: true

class Specodelic < Formula
  desc "Markdown specification format (Intent / Constraints / Model / Properties) and the spk CLI"
  homepage "https://github.com/charly-vibes/specodelic"
  version "0.16.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/specodelic/releases/download/v0.16.0/specodelic_0.16.0_darwin_arm64.tar.gz"
      sha256 "3274c029ab03df4e92623a1690a35f40628cdd9cb0046fcf779fdd95fca90888"
    end
    on_intel do
      url "https://github.com/charly-vibes/specodelic/releases/download/v0.16.0/specodelic_0.16.0_darwin_amd64.tar.gz"
      sha256 "cd65b506e415298bc2cfafbae4ea1ffa24eb5f126f70a719e8b779e6389b5359"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/specodelic/releases/download/v0.16.0/specodelic_0.16.0_linux_arm64.tar.gz"
        sha256 "c994065837d6d6b0c3eb1fb7570d8d0ad9d67f020dd2c54a6af7b5b419664e69"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/specodelic/releases/download/v0.16.0/specodelic_0.16.0_linux_amd64.tar.gz"
      sha256 "690438b7704c42f83607afa95f155f0e69943649e26086f9181b0b918e19dca9"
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
