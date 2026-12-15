# typed: false
# frozen_string_literal: true

class DulceDeLeche < Formula
  desc "Orchestrator for the charly-vibes tool ecosystem"
  homepage "https://github.com/charly-vibes/dulce-de-leche"
  version "0.14.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.3/ddl_0.14.3_darwin_arm64.tar.gz"
      sha256 "0b07955f4be62674c81e120fd112dde2ded1c938a5f6052ffec7d48e1f83e8eb"
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.3/ddl_0.14.3_darwin_amd64.tar.gz"
      sha256 "50c862fcf014baa0626327f6f61a05f496b963c43867161cd20ef568ad1335ca"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.3/ddl_0.14.3_linux_arm64.tar.gz"
        sha256 "84c53f28034eb070702ed40eb6706a1958a21080856d195d286c84fd1c89dc91"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.3/ddl_0.14.3_linux_amd64.tar.gz"
      sha256 "8d1f6a45db4472886c63dda167e1b503c136c958c12969f3a81dff315d033926"
    end
  end

  def install
    bin.install "ddl"
  end

  test do
    system "\#{bin}/ddl", "--version"
  end
end
