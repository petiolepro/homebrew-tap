# Written by tools/release for v0.8.0. Do not change it by hand.
class Petiole < Formula
  desc "Measure plants in photos with the Petiole API"
  homepage "https://github.com/petiolepro/petiole-cli"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.8.0/petiole_0.8.0_darwin_arm64.tar.gz"
      sha256 "d5a4d4451c7519fd530bfbe260c172d22cfa5e1ec0b0c4440e541e9b5bcfc679"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.8.0/petiole_0.8.0_darwin_amd64.tar.gz"
      sha256 "58a86f36ffeedbdd789593e7e51c877d0d75fa6bc9636e91fcbe5952d6d44ca3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.8.0/petiole_0.8.0_linux_arm64.tar.gz"
      sha256 "dbacb68d4f4ccfbfebcbeb8e4463e6d5f811e262f6317b3092188c86e5401571"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.8.0/petiole_0.8.0_linux_amd64.tar.gz"
      sha256 "a5355f576e51914aaecc81649cd0345682bb1208ea3ab770f771b21e385831ec"
    end
  end

  def install
    bin.install "petiole"
    generate_completions_from_executable(bin/"petiole", "completion", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "petiole 0.8.0", shell_output("#{bin}/petiole version")
  end
end
