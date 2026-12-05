# Written by tools/release for v0.9.0. Do not change it by hand.
class Petiole < Formula
  desc "Measure plants in photos with the Petiole API"
  homepage "https://github.com/petiolepro/petiole-cli"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.9.0/petiole_0.9.0_darwin_arm64.tar.gz"
      sha256 "683e91b6fed9faa843f56dd3bb1469ae2d2cc7d73a4d3f9776ce14d7d4adac06"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.9.0/petiole_0.9.0_darwin_amd64.tar.gz"
      sha256 "5667bb2824b653e259c6b5a545ebffd64476ab47237f2a2c0079bab1b48b2f7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.9.0/petiole_0.9.0_linux_arm64.tar.gz"
      sha256 "91eafa6293c86cc0f68dea788b243c0c838557bb89d406b7446b023114602ca8"
    end
    on_intel do
      url "https://github.com/petiolepro/petiole-cli/releases/download/v0.9.0/petiole_0.9.0_linux_amd64.tar.gz"
      sha256 "4a44e8ffa1e4018a8ca50ac27e73db5286699230db2d973e27efd67e5fab65be"
    end
  end

  def install
    bin.install "petiole"
    generate_completions_from_executable(bin/"petiole", "completion", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "petiole 0.9.0", shell_output("#{bin}/petiole version")
  end
end
