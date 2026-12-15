# typed: false
# frozen_string_literal: true

class DulceDeLeche < Formula
  desc "Orchestrator for the charly-vibes tool ecosystem"
  homepage "https://github.com/charly-vibes/dulce-de-leche"
  version "0.15.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.15.0/ddl_0.15.0_darwin_arm64.tar.gz"
      sha256 "1bcad342c99db16b88116e35ef5d3cf678807ac067687597bb80028d4789b7e0"
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.15.0/ddl_0.15.0_darwin_amd64.tar.gz"
      sha256 "8570d314a8fe6c08222278b1b8fa976abab5817cf06c7b98236fc0d16432edc1"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.15.0/ddl_0.15.0_linux_arm64.tar.gz"
        sha256 "aad45f875459bda66d7fa023f214d31afd783cfd0e8620f93688eed858b4d051"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.15.0/ddl_0.15.0_linux_amd64.tar.gz"
      sha256 "7addebea6c90f95724afc62f961ffea2c5285514efb6485233f53360527f45bf"
    end
  end

  def install
    bin.install "ddl"
  end

  test do
    system "\#{bin}/ddl", "--version"
  end
end
