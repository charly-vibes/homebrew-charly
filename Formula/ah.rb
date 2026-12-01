# typed: false
# frozen_string_literal: true

class Ah < Formula
  desc "Behavioral verification CLI for AI development workflows"
  homepage "https://github.com/charly-vibes/espectacular"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/espectacular/releases/download/v0.13.0/ah_0.13.0_darwin_arm64.tar.gz"
      sha256 "c35abe972af0b4ef63c56208faa06fc2e4b8fa7a8a0958272649863591a6ee23"
    end
    on_intel do
      url "https://github.com/charly-vibes/espectacular/releases/download/v0.13.0/ah_0.13.0_darwin_amd64.tar.gz"
      sha256 "39047800edf322ad2c5ae62c50b0c599a09128cff259c1b71750a60ec2de6c83"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/espectacular/releases/download/v0.13.0/ah_0.13.0_linux_arm64.tar.gz"
        sha256 "ca7a39c72aa7db8cd09c4b2d2c2c1c7d04b589c060f8fc652156f361f4968ff4"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/espectacular/releases/download/v0.13.0/ah_0.13.0_linux_amd64.tar.gz"
      sha256 "b29a31f1676b56bc073855477206bb40e32cef570532f80cd202b127d160d2a6"
    end
  end

  def install
    bin.install "ah"
    bin.install "espectacular"
  end

  test do
    system "\#{bin}/ah", "--version"
  end
end
