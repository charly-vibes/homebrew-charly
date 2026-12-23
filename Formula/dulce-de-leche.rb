# typed: false
# frozen_string_literal: true

class DulceDeLeche < Formula
  desc "Orchestrator for the charly-vibes tool ecosystem"
  homepage "https://github.com/charly-vibes/dulce-de-leche"
  version "0.15.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.15.2/ddl_0.15.2_darwin_arm64.tar.gz"
      sha256 "10b1cd87018f4bb11ea77426310055c38a1f88b789bcf24207f60c77e42dbaf5"
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.15.2/ddl_0.15.2_darwin_amd64.tar.gz"
      sha256 "93408bf23738324c78fee002a90c44ae90872a6ce11a9cd6bb12721cb73ff7a8"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.15.2/ddl_0.15.2_linux_arm64.tar.gz"
        sha256 "a66766f3864ec2d55d304bc345b76bfca016b8be8b8365ec793f618d0f750b5b"
      end
    end
    on_intel do
      url "https://github.com/charly-vibes/dulce-de-leche/releases/download/v0.15.2/ddl_0.15.2_linux_amd64.tar.gz"
      sha256 "635eebd5eedae6d544084df1a562f2e0a1a2287ba71f8d344b3cdf5733382810"
    end
  end

  def install
    bin.install "ddl"
  end

  test do
    system "\#{bin}/ddl", "--version"
  end
end
