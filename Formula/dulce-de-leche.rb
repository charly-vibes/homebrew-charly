# typed: false
# frozen_string_literal: true

class DulceDeLeche < Formula
  desc "Orchestrator for the charly-vibes tool ecosystem"
  homepage "https://github.com/charly-vibes/dulce-de-leche"
  version "0.14.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.1/ddl_0.14.1_darwin_arm64.tar.gz"
      sha256 "c80ec6af3f9f02186b6aaf4cafcb0eb66a4c9c150a80029fc54b5cfc6fca0074"
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.1/ddl_0.14.1_darwin_amd64.tar.gz"
      sha256 "7d5ebf0159c0f666faaaaf0bca79b7a4446b5abdb33c1d680f5248dc8efb0230"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.1/ddl_0.14.1_linux_arm64.tar.gz"
        sha256 "6be229bd6237c56c8a75c0eedb96e9fc2d0c34b8c411a25246233497ccf77592"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.14.1/ddl_0.14.1_linux_amd64.tar.gz"
      sha256 "ba69032e8c06a7b778d731393d75d9d64ead91e73630975ab2e886cdebea2f8a"
    end
  end

  def install
    bin.install "ddl"
  end

  test do
    system "\#{bin}/ddl", "--version"
  end
end
