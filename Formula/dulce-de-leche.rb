# typed: false
# frozen_string_literal: true

class DulceDeLeche < Formula
  desc "Orchestrator for the charly-vibes tool ecosystem"
  homepage "https://github.com/charly-vibes/dulce-de-leche"
  version "0.14.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.2/ddl_0.14.2_darwin_arm64.tar.gz"
      sha256 "88666bdbe9b2ef75b7523d530de60f9393ac6d48a9f655f76dc0d28ba0d49aa8"
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.2/ddl_0.14.2_darwin_amd64.tar.gz"
      sha256 "bdd1a9de34c9e1dc0059f24577e62cec13d92bd20ba3f1987b6d671f8546bf6e"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.2/ddl_0.14.2_linux_arm64.tar.gz"
        sha256 "101ab94f16e5b3b3a8ddf11b291b77ef449a7d02086279e882964d26611c0de5"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.2/ddl_0.14.2_linux_amd64.tar.gz"
      sha256 "777fc01a04e6dee33df5967e912a1d2630feed5535ec7dc4dc31c643dceb5706"
    end
  end

  def install
    bin.install "ddl"
  end

  test do
    system "\#{bin}/ddl", "--version"
  end
end
