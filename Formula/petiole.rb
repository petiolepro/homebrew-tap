# Written by tools/release for v0.5.0. Do not change it by hand.
class Petiole < Formula
  desc "Measure plants in photos with the Petiole API"
  homepage "https://github.com/petiolepro/petiole-cli"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.5.0/petiole_0.5.0_darwin_arm64.tar.gz"
      sha256 "773b9ff688669f1d03335dc8e7e99de029562afafaeb3e621f2650840e8094d4"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.5.0/petiole_0.5.0_darwin_amd64.tar.gz"
      sha256 "5bb20d1c09f2f8824a392714bfe00df795bb2015801e0c538a3027bcdfdde22c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.5.0/petiole_0.5.0_linux_arm64.tar.gz"
      sha256 "356b2d4785565d0ca6ff43f90d9de3270abb5d6768047de499e2ef11f4ab9384"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.5.0/petiole_0.5.0_linux_amd64.tar.gz"
      sha256 "b1814cd1d26e66d5d71cc5ba7a2883cf25e99dadc094405929abdb908470e7da"
    end
  end

  def install
    bin.install "petiole"
  end

  test do
    assert_match "petiole 0.5.0", shell_output("#{bin}/petiole version")
  end
end
