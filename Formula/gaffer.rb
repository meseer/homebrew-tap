class Gaffer < Formula
  desc "Shared agent automation, adversarial PR review workflows, and onboarding CLI"
  homepage "https://github.com/meseer/gaffer"
  version "0.6.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/meseer/gaffer/releases/download/v0.6.3/gaffer_v0.6.3_darwin_arm64.tar.gz"
      sha256 "335329e209e5481e353ed3ef79e2d0a483bb326193d5e504dba975f168e25c01"
    else
      url "https://github.com/meseer/gaffer/releases/download/v0.6.3/gaffer_v0.6.3_darwin_amd64.tar.gz"
      sha256 "39b145e4a0d22c0a1a6c86472c94e8a40e9d968e79d9a0e59112011d6571b2fb"
    end
  end

  on_linux do
    url "https://github.com/meseer/gaffer/releases/download/v0.6.3/gaffer_v0.6.3_linux_amd64.tar.gz"
    sha256 "f65de8a62bb2d08465e258dfe8ad99976714ed9106d34ac8f9f921a317248aa9"
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gaffer version")
  end
end
