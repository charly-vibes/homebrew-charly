# typed: false
# frozen_string_literal: true

class Bajan < Formula
  desc "Spec-driven knowledge-graph pipeline CLI"
  homepage "https://github.com/charly-vibes/bajan"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/bajan/releases/download/v0.4.1/bajan_0.4.1_darwin_arm64.tar.gz"
      sha256 "3667ba82667ad081ee0a8fd16eb61e5ef60fd9c467386696660294aba119a4ab"
    end
    on_intel do
      url "https://github.com/charly-vibes/bajan/releases/download/v0.4.1/bajan_0.4.1_darwin_amd64.tar.gz"
      sha256 "055bbb53850a8b01a94dc9fdac4f7d1e85e89b9e024ea92727001f078080f4fe"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/bajan/releases/download/v0.4.1/bajan_0.4.1_linux_arm64.tar.gz"
        sha256 "4f6c7693d76e25891213731bcf189ba5192c3d3b225525435e41b6f957ed48a0"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/bajan/releases/download/v0.4.1/bajan_0.4.1_linux_amd64.tar.gz"
      sha256 "015d8a938311a62bf27e96b720119dcc9a95454bceaef9fd5623de19dc562c1b"
    end
  end

  def install
    bin.install "bajan"
  end

  test do
    system "#{bin}/bajan", "--version"
  end
end
