class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.17.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.17.0/touchdown-darwin-arm64.tar.gz"
      sha256 "19f4d012b889d3d8652f69e204c1a88a3dc04039545c5da095c69b15c7e01b07"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.17.0/touchdown-darwin-x64.tar.gz"
      sha256 "fa0491cbda7e45c7c4f6dbabad705e6e0e917b895396178d20443c19e5352c85"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.17.0/touchdown-linux-arm64.tar.gz"
      sha256 "d57cc9d4737fa47239e24c6211c4fffeb6efc5650f19487665ae68b48752b726"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.17.0/touchdown-linux-x64.tar.gz"
      sha256 "c600e37245dd3c14433e9be7d0a3fddaab5c24455dcf5153cbbdbb9b7857d182"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
