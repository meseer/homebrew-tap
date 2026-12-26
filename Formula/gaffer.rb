class Gaffer < Formula
  desc "Shared agent automation, adversarial PR review workflows, and onboarding CLI"
  homepage "https://github.com/meseer/gaffer"
  version "0.4.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/meseer/gaffer/releases/download/v0.4.2/gaffer_v0.4.2_darwin_arm64.tar.gz"
      sha256 "d5881f2909306cb135bbf702d45e70cc9fa544ade07eeeb9e789ae125ebb7673"
    else
      url "https://github.com/meseer/gaffer/releases/download/v0.4.2/gaffer_v0.4.2_darwin_amd64.tar.gz"
      sha256 "ced76f3808a3a1c9884fdd0485b2498c4738d2c4cb76780f8cae6ff198b496d9"
    end
  end

  on_linux do
    url "https://github.com/meseer/gaffer/releases/download/v0.4.2/gaffer_v0.4.2_linux_amd64.tar.gz"
    sha256 "9d68a03c669c69edb84add40f072f2ee5de35ae0f015a1992a081747317c19a5"
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gaffer version")
  end
end
