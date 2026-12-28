# typed: false
# frozen_string_literal: true

class DulceDeLeche < Formula
  desc "Orchestrator for the charly-vibes tool ecosystem"
  homepage "https://github.com/charly-vibes/dulce-de-leche"
  version "0.16.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.16.0/ddl_0.16.0_darwin_arm64.tar.gz"
      sha256 "307474bbd0f8a6630628f922f8e6826dd929975dbe3928e9ab360ccaa380e87f"
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.16.0/ddl_0.16.0_darwin_amd64.tar.gz"
      sha256 "c9b1d64433013bf91ebd2fb5da23da951e53cf0ce4d6bfc916826f7bb08b9cdc"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.16.0/ddl_0.16.0_linux_arm64.tar.gz"
        sha256 "39aa2e21b34ce0548cec773ecee481140073082109f4d365561b23a2c068cd9a"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.16.0/ddl_0.16.0_linux_amd64.tar.gz"
      sha256 "3c3964c2ad0ebefc3c2c4ee0dbc68997b4ea70b800c74a11b3e8c850fdcb9023"
    end
  end

  def install
    bin.install "ddl"
  end

  test do
    system "\#{bin}/ddl", "--version"
  end
end
