class Gaffer < Formula
  desc "Shared agent automation, adversarial PR review workflows, and onboarding CLI"
  homepage "https://github.com/meseer/gaffer"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/meseer/gaffer/releases/download/v0.4.1/gaffer_v0.4.1_darwin_arm64.tar.gz"
      sha256 "b491a71e265bea801e2b7cbc74b1ff3250a77ca5807dafa96472a753b83c819d"
    else
      url "https://github.com/meseer/gaffer/releases/download/v0.4.1/gaffer_v0.4.1_darwin_amd64.tar.gz"
      sha256 "9b523affa93bc45a8b98023a7491abe7e52e8b4544e831e3b7eb1cc3f8b28f6b"
    end
  end

  on_linux do
    url "https://github.com/meseer/gaffer/releases/download/v0.4.1/gaffer_v0.4.1_linux_amd64.tar.gz"
    sha256 "1a0645b4b5d67305683c096a078d79de6a318673afe31b2ccb88e99ee4463d79"
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gaffer version")
  end
end
