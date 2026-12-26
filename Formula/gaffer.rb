class Gaffer < Formula
  desc "Shared agent automation, adversarial PR review workflows, and onboarding CLI"
  homepage "https://github.com/meseer/gaffer"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/meseer/gaffer/releases/download/v0.4.0/gaffer_v0.4.0_darwin_arm64.tar.gz"
      sha256 "f47e578d9912e8e8017f425d021530d6b2f80729a679db3e6d3d6ed152c1b1c0"
    else
      url "https://github.com/meseer/gaffer/releases/download/v0.4.0/gaffer_v0.4.0_darwin_amd64.tar.gz"
      sha256 "4b64ced94865dd4d874a29ef39ad5824cafb1b74e1c75b25e9c2c8f6e3c9be57"
    end
  end

  on_linux do
    url "https://github.com/meseer/gaffer/releases/download/v0.4.0/gaffer_v0.4.0_linux_amd64.tar.gz"
    sha256 "8c9640954757d1eb50d04867c8c9834f6babb8de1b36d55cb862c29dca92e076"
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gaffer version")
  end
end
