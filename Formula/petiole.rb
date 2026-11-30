# Written by tools/release for v0.2.0. Do not change it by hand.
class Petiole < Formula
  desc "Measure plants in photos with the Petiole API"
  homepage "https://github.com/petiolepro/petiole-cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.2.0/petiole_0.2.0_darwin_arm64.tar.gz"
      sha256 "9468f115bca0c8f3016e2bb9ea1b1c0ad1eded9ecbc49fc4c04dbd922e3e1ed5"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.2.0/petiole_0.2.0_darwin_amd64.tar.gz"
      sha256 "2dfad38e1a3f4ae55d1c0635483a81d2e8cd9871a7ad3c878a0ceffdb5f2fa3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.2.0/petiole_0.2.0_linux_arm64.tar.gz"
      sha256 "db47039f2dbd3e1dd3ee75e67326ee16d13ef496aaa7cb700a2f45b4ebe38d22"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.2.0/petiole_0.2.0_linux_amd64.tar.gz"
      sha256 "2a74bde00fc0d962cb6389d2409bd31383c84a669e02364561e7fbbced9e19f2"
    end
  end

  def install
    bin.install "petiole"
  end

  test do
    assert_match "petiole 0.2.0", shell_output("#{bin}/petiole version")
  end
end
