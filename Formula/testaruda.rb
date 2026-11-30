# typed: false
# frozen_string_literal: true

class Testaruda < Formula
  desc "Language-agnostic test selection engine"
  homepage "https://github.com/charly-vibes/testaruda"
  version "0.5.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/testaruda/releases/download/v0.5.11/testaruda_0.5.11_darwin_arm64.tar.gz"
      sha256 "c58581d64722ea569dd10863f2be219c964182410be8ea214f3aefb8890af0e4"
    end
    on_intel do
      url "https://github.com/charly-vibes/testaruda/releases/download/v0.5.11/testaruda_0.5.11_darwin_amd64.tar.gz"
      sha256 "b10399b7972e70fa358be4b5d6b8899b7a8380f36e7768bcef2d11295bf55702"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/testaruda/releases/download/v0.5.11/testaruda_0.5.11_linux_arm64.tar.gz"
        sha256 "2a6d11cf8d9ee6b521dced30c1893af61443fc6e2a19d8c84cff421da1d9c296"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/testaruda/releases/download/v0.5.11/testaruda_0.5.11_linux_amd64.tar.gz"
      sha256 "fe8e001823702e96f8d001555b084ad6910a88dfc0fe22a84c2ea58c03334d91"
    end
  end

  def install
    bin.install "testaruda"
    bin.install "testaruda-adapter-rust"
    bin.install "testaruda-adapter-python"
    bin.install "testaruda-adapter-typescript"
    bin.install "testaruda-adapter-clojure"
  end

  test do
    system "\#{bin}/testaruda", "--version"
  end
end
