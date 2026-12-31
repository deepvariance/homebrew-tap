class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.14.0/touchdown-darwin-arm64.tar.gz"
      sha256 "8ce40c20780caa86b1a8aa7cb65014daf751b4e6bdca29ffa60fddd058d2decd"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.14.0/touchdown-darwin-x64.tar.gz"
      sha256 "68eaa0d314362c614fe17cc97f49494b5f613477052c0fce73b4d32ac581a407"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.14.0/touchdown-linux-arm64.tar.gz"
      sha256 "fa71a798c0d6a449b0d204eb5bd5bf530998a231cc94460978f45850f27aca20"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.14.0/touchdown-linux-x64.tar.gz"
      sha256 "206c8fda60b63c4323063eea3d988ad5d0fb94cd2ba13920d54fdfcd5c454aaf"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
