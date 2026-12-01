# typed: false
# frozen_string_literal: true

class Wai < Formula
  desc "Workflow manager for AI-driven development"
  homepage "https://github.com/charly-vibes/wai"
  version "2026.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/wai/releases/download/v2026.12.1/wai_2026.12.1_darwin_arm64.tar.gz"
      sha256 "deaa0fa1399ed480bc85cbcf7ea24c254f37d8a38e2c71f6006cd25d7c455a9a"
    end
    on_intel do
      url "https://github.com/charly-vibes/wai/releases/download/v2026.12.1/wai_2026.12.1_darwin_amd64.tar.gz"
      sha256 "827c9a2b47f8fb3b42ac08b8ec87f17bd9598a532b9cc03507ad92191ca5de4d"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/wai/releases/download/v2026.12.1/wai_2026.12.1_linux_arm64.tar.gz"
        sha256 "3e7ee897961032f0968fb0638762708a2172b91fbb5743f1f698337c191cd701"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/wai/releases/download/v2026.12.1/wai_2026.12.1_linux_amd64.tar.gz"
      sha256 "aeae8f4bafd381b8a983e69965cf7c2813463c3177a2f4f858d5f3e4550b81b8"
    end
  end

  def install
    bin.install "wai"
  end

  test do
    system "\#{bin}/wai", "--version"
  end
end
