# Written by tools/release for v0.6.0. Do not change it by hand.
class Petiole < Formula
  desc "Measure plants in photos with the Petiole API"
  homepage "https://github.com/petiolepro/petiole-cli"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.6.0/petiole_0.6.0_darwin_arm64.tar.gz"
      sha256 "4ffbb6fd1a77444d24e095e322c71b6b76abe05a703e5a5c09b88680f3aa7b69"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.6.0/petiole_0.6.0_darwin_amd64.tar.gz"
      sha256 "7861463499253a311c41100e21ebea9dc5b86476a6a1494293c7049cbc33833e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.6.0/petiole_0.6.0_linux_arm64.tar.gz"
      sha256 "8fcb80db452908ddf2d8614ccb7b671296f176acc02a4d689cb332a49c76dad0"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.6.0/petiole_0.6.0_linux_amd64.tar.gz"
      sha256 "6c189d46c687d4f497f14f14c67e264e858340e2fd9f2f6a6e0a4612398d00eb"
    end
  end

  def install
    bin.install "petiole"
  end

  test do
    assert_match "petiole 0.6.0", shell_output("#{bin}/petiole version")
  end
end
