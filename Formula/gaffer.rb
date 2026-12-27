class Gaffer < Formula
  desc "Shared agent automation, adversarial PR review workflows, and onboarding CLI"
  homepage "https://github.com/meseer/gaffer"
  version "0.6.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/meseer/gaffer/releases/download/v0.6.2/gaffer_v0.6.2_darwin_arm64.tar.gz"
      sha256 "ddea88e0fd8aa1b76942cb7fbbe54fca9ac385a02918deacd0ab968319cdfe36"
    else
      url "https://github.com/meseer/gaffer/releases/download/v0.6.2/gaffer_v0.6.2_darwin_amd64.tar.gz"
      sha256 "5c4be329ca4a7c131cee39e41e382dd406e05f7e62ba9062240cec6171e989b9"
    end
  end

  on_linux do
    url "https://github.com/meseer/gaffer/releases/download/v0.6.2/gaffer_v0.6.2_linux_amd64.tar.gz"
    sha256 "0ea106a72087ef5e75cf36e241cd435653a2bb021ad29e842158b46a1db9d2c2"
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gaffer version")
  end
end
