class Gaffer < Formula
  desc "Shared agent automation, adversarial PR review workflows, and onboarding CLI"
  homepage "https://github.com/meseer/gaffer"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/meseer/gaffer/releases/download/v0.5.0/gaffer_v0.5.0_darwin_arm64.tar.gz"
      sha256 "fb219a43487d6f9fb606ccb8b455bc8bbc503ad183b589892e3acad144a8caf4"
    else
      url "https://github.com/meseer/gaffer/releases/download/v0.5.0/gaffer_v0.5.0_darwin_amd64.tar.gz"
      sha256 "cb24a07702cb1b27d25ec4a1c37392866fe235aa1166fb714cf652ebcf72897c"
    end
  end

  on_linux do
    url "https://github.com/meseer/gaffer/releases/download/v0.5.0/gaffer_v0.5.0_linux_amd64.tar.gz"
    sha256 "0101342147b4f8e442e5c7808dca6664d4010734b98183079187ffae9c2b92ee"
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gaffer version")
  end
end
