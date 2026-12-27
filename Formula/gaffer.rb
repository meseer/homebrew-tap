class Gaffer < Formula
  desc "Shared agent automation, adversarial PR review workflows, and onboarding CLI"
  homepage "https://github.com/meseer/gaffer"
  version "0.6.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/meseer/gaffer/releases/download/v0.6.5/gaffer_v0.6.5_darwin_arm64.tar.gz"
      sha256 "1dc5ba080310ad7dca26de9d74218692841af48c002781376fe1414884e69dd9"
    else
      url "https://github.com/meseer/gaffer/releases/download/v0.6.5/gaffer_v0.6.5_darwin_amd64.tar.gz"
      sha256 "c3b2f3b104b33012ece300dd94453472f957c7f187ce3a7e932537e82d943d40"
    end
  end

  on_linux do
    url "https://github.com/meseer/gaffer/releases/download/v0.6.5/gaffer_v0.6.5_linux_amd64.tar.gz"
    sha256 "33123808316bc56e32d68a76296b3e236c586accb002862f6034af69f2d70686"
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gaffer version")
  end
end
