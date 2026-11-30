# typed: false
# frozen_string_literal: true

class Ah < Formula
  desc "Behavioral verification CLI for AI development workflows"
  homepage "https://github.com/charly-vibes/espectacular"
  version "0.12.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/espectacular/releases/download/v0.12.5/ah_0.12.5_darwin_arm64.tar.gz"
      sha256 "c6446e3174f321467ae0803f525261cba3c24efd36ae47ab958485766d25a18a"
    end
    on_intel do
      url "https://github.com/charly-vibes/espectacular/releases/download/v0.12.5/ah_0.12.5_darwin_amd64.tar.gz"
      sha256 "84542933854256bcb300d40d6193dd5bdfc9d03d248e7f7301bd79f33e63401f"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/espectacular/releases/download/v0.12.5/ah_0.12.5_linux_arm64.tar.gz"
        sha256 "56c6dca6712254b8b7e895740b3bf71092ea15df5adaee337b48c145a6a84bb4"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/espectacular/releases/download/v0.12.5/ah_0.12.5_linux_amd64.tar.gz"
      sha256 "7d68b34b994bf2d6eac4011fe0fe4c2a2c1f1a8550ee8d02023495314637ceb6"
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
