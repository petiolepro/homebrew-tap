# Written by tools/release for v0.1.0. Do not change it by hand.
class Petiole < Formula
  desc "Measure plants in photos with the Petiole API"
  homepage "https://github.com/petiolepro/petiole-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.1.0/petiole_0.1.0_darwin_arm64.tar.gz"
      sha256 "343e671da8c4d288879e12d01cff691052661292cc7d610c3daa02ab2a5b5c23"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.1.0/petiole_0.1.0_darwin_amd64.tar.gz"
      sha256 "d3dd8d30b4b6693e44ea1e392e99c3f9aa6cb2502d97be01dce320dba94b37f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.1.0/petiole_0.1.0_linux_arm64.tar.gz"
      sha256 "55896da85a4437cc277bec9824158e78bea3fac5b4d6d93afbf491e380226e94"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.1.0/petiole_0.1.0_linux_amd64.tar.gz"
      sha256 "be977c72c946268a4d654c0c996bda651c3efd117a46223224d2e8e3a0128cf6"
    end
  end

  def install
    bin.install "petiole"
  end

  test do
    assert_match "petiole 0.1.0", shell_output("#{bin}/petiole version")
  end
end
