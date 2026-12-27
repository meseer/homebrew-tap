class Gaffer < Formula
  desc "Shared agent automation, adversarial PR review workflows, and onboarding CLI"
  homepage "https://github.com/meseer/gaffer"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/meseer/gaffer/releases/download/v0.6.0/gaffer_v0.6.0_darwin_arm64.tar.gz"
      sha256 "ba7bf189e8be5f6ad4ad605dd458c7d450050258e82f7a179db14f522aacb78f"
    else
      url "https://github.com/meseer/gaffer/releases/download/v0.6.0/gaffer_v0.6.0_darwin_amd64.tar.gz"
      sha256 "4838e42623a66dd5348ccc0212403da2940180c8a4a018e00a763e70f2d87f38"
    end
  end

  on_linux do
    url "https://github.com/meseer/gaffer/releases/download/v0.6.0/gaffer_v0.6.0_linux_amd64.tar.gz"
    sha256 "038081a41dd198df6c75027203b8ca8608745d2c9129eca8e5c0ad190566cd41"
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gaffer version")
  end
end
