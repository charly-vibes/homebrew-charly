# typed: false
# frozen_string_literal: true

class Pretender < Formula
  desc "Structural code-quality checker for multiple languages"
  homepage "https://github.com/charly-vibes/pretender"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/pretender/releases/download/v0.14.0/pretender_0.14.0_darwin_arm64.tar.gz"
      sha256 "a36a8ea16445e9efe905a5b82e7c7d4f6845b0fd6c43d97e4c885951337bac98"
    end
    on_intel do
      url "https://github.com/charly-vibes/pretender/releases/download/v0.14.0/pretender_0.14.0_darwin_amd64.tar.gz"
      sha256 "c58e634e61e8919c7555bd6d93711e53e3491eb8ef577b041fda5f9ae3bbf340"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/pretender/releases/download/v0.14.0/pretender_0.14.0_linux_arm64.tar.gz"
        sha256 "819d4e090b37218e24b17c472d6bbece11bc3d789859f7e783674a5c3aad0320"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/pretender/releases/download/v0.14.0/pretender_0.14.0_linux_amd64.tar.gz"
      sha256 "3cb9d4522546eb3d983a8d23f12f89eb76f4b8933e2e8f5db777a5e229383ff2"
    end
  end

  def install
    bin.install "pretender"
  end

  test do
    system "\#{bin}/pretender", "--version"
  end
end
