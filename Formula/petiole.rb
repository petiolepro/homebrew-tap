# Written by tools/release for v0.2.1. Do not change it by hand.
class Petiole < Formula
  desc "Measure plants in photos with the Petiole API"
  homepage "https://github.com/petiolepro/petiole-cli"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.2.1/petiole_0.2.1_darwin_arm64.tar.gz"
      sha256 "4432db0f07e7245e19f7de7c3f46522a0f5e2b469a66142d4790be09c4caf208"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.2.1/petiole_0.2.1_darwin_amd64.tar.gz"
      sha256 "f49d0e681a3d60d8d3fca867fe760e66192b869b10d1b9f74575359cc407d9c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.2.1/petiole_0.2.1_linux_arm64.tar.gz"
      sha256 "e46d6ea71f85afdaf8a4ba6a43b167111d64f1ba854c37d1d37773678b7906eb"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.2.1/petiole_0.2.1_linux_amd64.tar.gz"
      sha256 "c1105a0af8b5590858a141777eedb55e99be72dfdc7755c5046ee9ac6edbc4c7"
    end
  end

  def install
    bin.install "petiole"
  end

  test do
    assert_match "petiole 0.2.1", shell_output("#{bin}/petiole version")
  end
end
