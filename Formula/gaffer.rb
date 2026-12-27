class Gaffer < Formula
  desc "Shared agent automation, adversarial PR review workflows, and onboarding CLI"
  homepage "https://github.com/meseer/gaffer"
  version "0.6.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/meseer/gaffer/releases/download/v0.6.4/gaffer_v0.6.4_darwin_arm64.tar.gz"
      sha256 "a84bd481be6ec5ee1b494bb4ed4deabd569a80b7207cc77719ac134156ba3495"
    else
      url "https://github.com/meseer/gaffer/releases/download/v0.6.4/gaffer_v0.6.4_darwin_amd64.tar.gz"
      sha256 "98bdf225ee3d7200adca13455027898028628a800111e1f6979aa2334c4b5fe1"
    end
  end

  on_linux do
    url "https://github.com/meseer/gaffer/releases/download/v0.6.4/gaffer_v0.6.4_linux_amd64.tar.gz"
    sha256 "58b222b78444bc17ed2ecba934fbe04022243ae5164531416627532970dffd90"
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gaffer version")
  end
end
