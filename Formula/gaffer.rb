class Gaffer < Formula
  desc "Shared agent automation, adversarial PR review workflows, and runner CLI"
  homepage "https://github.com/meseer/gaffer"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/meseer/gaffer/releases/download/v#{version}/gaffer_v#{version}_darwin_arm64.tar.gz"
      sha256 "3879c7a6ba1867563ffb10286376da833ced92695451ab93577aef7d3adb0fce"
    end

    on_intel do
      url "https://github.com/meseer/gaffer/releases/download/v#{version}/gaffer_v#{version}_darwin_amd64.tar.gz"
      sha256 "b909353cb20c21f093c32eb416c952095974bc1988d7ce7eecddeb7599d8d4de"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/meseer/gaffer/releases/download/v#{version}/gaffer_v#{version}_linux_amd64.tar.gz"
      sha256 "5ca429e71428d7e4fbfb2986396469c0af12c5a65a5d4cf6184112d10fb63b48"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer v#{version}", shell_output("#{bin}/gaffer version")
  end
end
