class Gaffer < Formula
  desc "Shared agent automation, adversarial PR review workflows, and runner CLI"
  homepage "https://github.com/meseer/gaffer"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/meseer/gaffer/releases/download/v#{version}/gaffer_v#{version}_darwin_arm64.tar.gz"
      sha256 "c81b6ece0bfab32e6d5df70d36329aa00dca2e0163f39b71c1da65a10fcffeeb"
    end

    on_intel do
      url "https://github.com/meseer/gaffer/releases/download/v#{version}/gaffer_v#{version}_darwin_amd64.tar.gz"
      sha256 "db85db3e6f9159537b523fad5437a478a61ab45dade5a7199a7229fda5551a5e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/meseer/gaffer/releases/download/v#{version}/gaffer_v#{version}_linux_amd64.tar.gz"
      sha256 "7123b8ef936e60e1e979f174c2c3ad545c3d1597f96e9e5c0478da571253b583"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer v#{version}", shell_output("#{bin}/gaffer version")
  end
end
