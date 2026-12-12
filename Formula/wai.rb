# typed: false
# frozen_string_literal: true

class Wai < Formula
  desc "Workflow manager for AI-driven development"
  homepage "https://github.com/charly-vibes/wai"
  version "2026.12.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/wai/releases/download/v2026.12.2/wai_2026.12.2_darwin_arm64.tar.gz"
      sha256 "eb598fba16748da8fcf3d634e46e20744447463837bafef37a70e79674a2ae1c"
    end
    on_intel do
      url "https://github.com/charly-vibes/wai/releases/download/v2026.12.2/wai_2026.12.2_darwin_amd64.tar.gz"
      sha256 "59d63361f18912aaa4c5452997089ae915da6e20c31151ca3f82648bc6817b61"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/wai/releases/download/v2026.12.2/wai_2026.12.2_linux_arm64.tar.gz"
        sha256 "4a362301cbe93de6a2473f7bfab080ee3f06ba3084f7e8209250f40aed6b4477"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/wai/releases/download/v2026.12.2/wai_2026.12.2_linux_amd64.tar.gz"
      sha256 "e25d18c0d59791d9c54c1fc6e02f463eb68821b2298fc17e45b02847a15a73a5"
    end
  end

  def install
    bin.install "wai"
  end

  test do
    system "\#{bin}/wai", "--version"
  end
end
