# Written by tools/release for v0.3.0. Do not change it by hand.
class Petiole < Formula
  desc "Measure plants in photos with the Petiole API"
  homepage "https://github.com/petiolepro/petiole-cli"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.3.0/petiole_0.3.0_darwin_arm64.tar.gz"
      sha256 "11b41f271ca28eb09fe41790f716281dc665b328a63c6164d407d2d45d8e8651"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.3.0/petiole_0.3.0_darwin_amd64.tar.gz"
      sha256 "a1a096f07e9ed2eb49a547a3ca8ed4b7bb9a0875c2decae3cadd8b77d6a03b8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.3.0/petiole_0.3.0_linux_arm64.tar.gz"
      sha256 "e2bd4700bdbd152f22e7894768eb2f906514d2ee498012ec937d318d1e197367"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.3.0/petiole_0.3.0_linux_amd64.tar.gz"
      sha256 "7296d6fd1a02d32a951a2630ade325809745359e42fcd5b38db993b5d6667ab9"
    end
  end

  def install
    bin.install "petiole"
  end

  test do
    assert_match "petiole 0.3.0", shell_output("#{bin}/petiole version")
  end
end
