# typed: false
# frozen_string_literal: true

class DulceDeLeche < Formula
  desc "Orchestrator for the charly-vibes tool ecosystem"
  homepage "https://github.com/charly-vibes/dulce-de-leche"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.12.0/ddl_0.12.0_darwin_arm64.tar.gz"
      sha256 "0c9a048cd35d4abd57a69d035ba792681cc9f61a1fc9d505cc9fe32d2d2e5542"
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.12.0/ddl_0.12.0_darwin_amd64.tar.gz"
      sha256 "87f790287924355bc7a8b49b82278004d47d42cdb41c6ccb4e1405ffc0b95579"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.12.0/ddl_0.12.0_linux_arm64.tar.gz"
        sha256 "a1370ffe3ddad151a63cea583d199c201c8cbb0ea90313c9c28b6b997d2001e9"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.12.0/ddl_0.12.0_linux_amd64.tar.gz"
      sha256 "9cee7e3f5650e02ae3307f7dcd6cca5861f8a4b85e149014acdddfcbee250365"
    end
  end

  def install
    bin.install "ddl"
  end

  test do
    system "\#{bin}/ddl", "--version"
  end
end
