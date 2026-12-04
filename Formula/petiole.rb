# Written by tools/release for v0.7.0. Do not change it by hand.
class Petiole < Formula
  desc "Measure plants in photos with the Petiole API"
  homepage "https://github.com/petiolepro/petiole-cli"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.7.0/petiole_0.7.0_darwin_arm64.tar.gz"
      sha256 "d1dab90140f8079157d748f1f981d30457e5debe169fddd941bd488f449f3d03"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.7.0/petiole_0.7.0_darwin_amd64.tar.gz"
      sha256 "913ce59503f776465568341d3dadd097742cdc63e1628f2a957d7058bca13847"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.7.0/petiole_0.7.0_linux_arm64.tar.gz"
      sha256 "66ab9ce922410698c83527dda9bb6948421e02255a0dcbf648aab61b9811c57f"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.7.0/petiole_0.7.0_linux_amd64.tar.gz"
      sha256 "bdd543791fb9b57dbd76bbb2529ed9a1ae070a11bf6630124b1a7bf970fe9a18"
    end
  end

  def install
    bin.install "petiole"
    generate_completions_from_executable(bin/"petiole", "completion", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "petiole 0.7.0", shell_output("#{bin}/petiole version")
  end
end
