class Gaffer < Formula
  desc "Shared agent automation, adversarial PR review workflows, and runner CLI"
  homepage "https://github.com/meseer/gaffer"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/meseer/gaffer/releases/download/v#{version}/gaffer_v#{version}_darwin_arm64.tar.gz"
      sha256 "81e994eced67aa92add7825fab48dea38aa078b01d388d8a3093b5cf91901a3f"
    end

    on_intel do
      url "https://github.com/meseer/gaffer/releases/download/v#{version}/gaffer_v#{version}_darwin_amd64.tar.gz"
      sha256 "d92094fed01da4793d51dbb7af6022d4c23dedeeeacaa1ba4a0378c3d5730c21"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/meseer/gaffer/releases/download/v#{version}/gaffer_v#{version}_linux_amd64.tar.gz"
      sha256 "2e61b0b3889e3e4014471fca913e5cd3a10ef54bf59c6ca7bb26146595ccabfe"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer v#{version}", shell_output("#{bin}/gaffer version")
  end
end
