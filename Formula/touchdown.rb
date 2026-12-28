class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.8.0/touchdown-darwin-arm64.tar.gz"
      sha256 "3edc8ddb03ce4be9b295cb2efcb71b947459f9492f644e2d227793034ba5f29c"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.8.0/touchdown-darwin-x64.tar.gz"
      sha256 "93bfeba9335f0c6f2b8286293580612d60b6baad20ba7a6fc4fd51d73e432581"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.8.0/touchdown-linux-arm64.tar.gz"
      sha256 "dbf34293405dc7ddcb49e682ed584571207b12d31e6c9b85950447f20f3d67a6"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.8.0/touchdown-linux-x64.tar.gz"
      sha256 "94edae4bb47e7fa40b7adada565e33d1360de4c16504f97747508431f759c765"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
