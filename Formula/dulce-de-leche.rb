# typed: false
# frozen_string_literal: true

class DulceDeLeche < Formula
  desc "Orchestrator for the charly-vibes tool ecosystem"
  homepage "https://github.com/charly-vibes/dulce-de-leche"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.13.0/ddl_0.13.0_darwin_arm64.tar.gz"
      sha256 "62cd70006344aa8879a40d7c47dc98ad7f5892d19bf97ff074cf75a8fbce6865"
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.13.0/ddl_0.13.0_darwin_amd64.tar.gz"
      sha256 "9c706ec9507576f16851c4b51d6785605a474b26a3462df6ca8f47671e583854"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.13.0/ddl_0.13.0_linux_arm64.tar.gz"
        sha256 "7d452a79f68da14dd04452d197414fed6525e091f9fa83033841f491c71d6fd5"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.13.0/ddl_0.13.0_linux_amd64.tar.gz"
      sha256 "c9d6fd25b978f777462471fd77e6b5d6747db261b0a168578fc8e46fa8047e35"
    end
  end

  def install
    bin.install "ddl"
  end

  test do
    system "\#{bin}/ddl", "--version"
  end
end
