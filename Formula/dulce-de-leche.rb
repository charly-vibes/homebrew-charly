# typed: false
# frozen_string_literal: true

class DulceDeLeche < Formula
  desc "Orchestrator for the charly-vibes tool ecosystem"
  homepage "https://github.com/charly-vibes/dulce-de-leche"
  version "0.15.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.15.1/ddl_0.15.1_darwin_arm64.tar.gz"
      sha256 "95750a7aea4808e7a51df39101efbd6e07c7c76b8816cd2f77150d4942298930"
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.15.1/ddl_0.15.1_darwin_amd64.tar.gz"
      sha256 "263ff840de54179c0903627ba3f6af7d624f67200d6178b183aea7bc4b3c367b"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.15.1/ddl_0.15.1_linux_arm64.tar.gz"
        sha256 "7fd8edd3e0c705029d402eda7de48ffe4761e8e416c7a668d9aa93f22c44581d"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.15.1/ddl_0.15.1_linux_amd64.tar.gz"
      sha256 "b420516fe2a71b793bc24e4fa795d66252410884652889d45f2f06e2ffcbfac8"
    end
  end

  def install
    bin.install "ddl"
  end

  test do
    system "\#{bin}/ddl", "--version"
  end
end
