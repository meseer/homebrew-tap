class Gaffer < Formula
  desc "Shared agent automation, adversarial PR review workflows, and runner CLI"
  homepage "https://github.com/meseer/gaffer"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/meseer/gaffer/releases/download/v#{version}/gaffer_v#{version}_darwin_arm64.tar.gz"
      sha256 "6c1defcb4770df91ef64948539e07b62138475c589c684610a717dd88ac5b731"
    end

    on_intel do
      url "https://github.com/meseer/gaffer/releases/download/v#{version}/gaffer_v#{version}_darwin_amd64.tar.gz"
      sha256 "2ad5b9815888d58ba4521329393b9fa504a667fa4ab1e69190e6cf495aa1689a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/meseer/gaffer/releases/download/v#{version}/gaffer_v#{version}_linux_amd64.tar.gz"
      sha256 "e574f333d089dc7b37f59fdb1db213c6fe718291a3ef1fb8f11e9df648f0209a"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer v#{version}", shell_output("#{bin}/gaffer version")
  end
end
