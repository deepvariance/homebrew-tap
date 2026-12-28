class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.9.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.9.2/touchdown-darwin-arm64.tar.gz"
      sha256 "5486ad67c181373acc8fbce190161d9dfbdecdca16ba2ca00aa803451bf62bc5"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.9.2/touchdown-darwin-x64.tar.gz"
      sha256 "36085e6e8850c9bb627fc17576e6dd2f457ae94e67d771d11f2869e190bd0b07"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.9.2/touchdown-linux-arm64.tar.gz"
      sha256 "e979e95ea572952b40fff8cc9197f99574b81ebc64d6fa57baa115dae5c3770c"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.9.2/touchdown-linux-x64.tar.gz"
      sha256 "0fab5f416c26cbe2d42f9f1f4cf35b6e22a42056c15b2121163372f80c93b027"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
