class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.4.1/touchdown-darwin-arm64.tar.gz"
      sha256 "38d15cb745e99cdc702b75249ba5beddb001b5f2410625aec71510dd324e563e"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.4.1/touchdown-darwin-x64.tar.gz"
      sha256 "84214394400ead702665f49130e2289b554a47a6a3a3b8ba062b5f555e1c7547"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.4.1/touchdown-linux-arm64.tar.gz"
      sha256 "0bdeceea7f2011786f83b81da1195b78310c9886ccb94d924adecb467a1eb833"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.4.1/touchdown-linux-x64.tar.gz"
      sha256 "fa06b6e47477f901efc582687254c2cc7eb45b2f78efc543b50e02c533dd68e8"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
