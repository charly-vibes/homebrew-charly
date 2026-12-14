# typed: false
# frozen_string_literal: true

class DulceDeLeche < Formula
  desc "Orchestrator for the charly-vibes tool ecosystem"
  homepage "https://github.com/charly-vibes/dulce-de-leche"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.0/ddl_0.14.0_darwin_arm64.tar.gz"
      sha256 "067af5c207a81ef4587a00b96733e072af30dda2754c3aaeddcf0e93a99945d1"
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.0/ddl_0.14.0_darwin_amd64.tar.gz"
      sha256 "22c2a40f1410537b250dd0ccd80b0ad9e22b74f7f0cd6fcfae1eb677f86b6879"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.0/ddl_0.14.0_linux_arm64.tar.gz"
        sha256 "e30596b0e938b36a6273ebbad2c18dc7b5f35744793cc8d52a12c785999c6c50"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.0/ddl_0.14.0_linux_amd64.tar.gz"
      sha256 "89083cfee96f983a954a863182fce8bf024d43f839f301eb0dc4dc076653dd5e"
    end
  end

  def install
    bin.install "ddl"
  end

  test do
    system "\#{bin}/ddl", "--version"
  end
end
