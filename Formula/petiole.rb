# Written by tools/release for v0.4.0. Do not change it by hand.
class Petiole < Formula
  desc "Measure plants in photos with the Petiole API"
  homepage "https://github.com/petiolepro/petiole-cli"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.4.0/petiole_0.4.0_darwin_arm64.tar.gz"
      sha256 "8f922ce145f1ed3c5fe2c69a70b592c065ed16207ff1bba98c2472285e76a5db"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.4.0/petiole_0.4.0_darwin_amd64.tar.gz"
      sha256 "4a73c020846db9c2cd71149ee73ee478f91c712b94ab6898b142c10e00479ba6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.4.0/petiole_0.4.0_linux_arm64.tar.gz"
      sha256 "33c8fde810b3e6f77dd31a897b6049f0ba94f5862a5949a0dcbfc85e813b1a87"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.4.0/petiole_0.4.0_linux_amd64.tar.gz"
      sha256 "513d48398420601413443603a64f4d57474f443300e09c358a88937ce05c2199"
    end
  end

  def install
    bin.install "petiole"
  end

  test do
    assert_match "petiole 0.4.0", shell_output("#{bin}/petiole version")
  end
end
