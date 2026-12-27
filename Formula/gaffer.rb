class Gaffer < Formula
  desc "Shared agent automation, adversarial PR review workflows, and onboarding CLI"
  homepage "https://github.com/meseer/gaffer"
  version "0.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/meseer/gaffer/releases/download/v0.6.1/gaffer_v0.6.1_darwin_arm64.tar.gz"
      sha256 "90b1a173d68874d8993865c736f10fc49ff7679df8a8702ac725f62ded920ff0"
    else
      url "https://github.com/meseer/gaffer/releases/download/v0.6.1/gaffer_v0.6.1_darwin_amd64.tar.gz"
      sha256 "9e7d7e97c9e37a5bf8f3566f021cf84b4ebd1846a8a6d64715b679aa991ef782"
    end
  end

  on_linux do
    url "https://github.com/meseer/gaffer/releases/download/v0.6.1/gaffer_v0.6.1_linux_amd64.tar.gz"
    sha256 "0058d08974ae9abad0cb8aab1254d11c00e424c54b7901d734e7a715ef8df494"
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gaffer version")
  end
end
