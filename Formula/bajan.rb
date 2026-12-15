# typed: false
# frozen_string_literal: true

class Bajan < Formula
  desc "Spec-driven knowledge-graph pipeline CLI"
  homepage "https://github.com/charly-vibes/bajan"
  version "0.4.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/bajan/releases/download/v0.4.2/bajan_0.4.2_darwin_arm64.tar.gz"
      sha256 "0e0b5da73403c8133e74c7de889e7bf6d267a6aaf6df1f036d42b9560b2d941a"
    end
    on_intel do
      url "https://github.com/charly-vibes/bajan/releases/download/v0.4.2/bajan_0.4.2_darwin_amd64.tar.gz"
      sha256 "3dbba824e3594b24a7d785d10bc993ab43098ad131d489d630af44f73b174a52"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/bajan/releases/download/v0.4.2/bajan_0.4.2_linux_arm64.tar.gz"
        sha256 "caa9bbdcdab38d01e2ee1264bcf3d217d6d325dccdad0f95d5e28a132609f412"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/bajan/releases/download/v0.4.2/bajan_0.4.2_linux_amd64.tar.gz"
      sha256 "08806f3bc50b3f9dda124bc80e45e037ed37a1859db9d643b43d89ab4a1e880c"
    end
  end

  def install
    bin.install "bajan"
  end

  test do
    system "#{bin}/bajan", "--version"
  end
end
