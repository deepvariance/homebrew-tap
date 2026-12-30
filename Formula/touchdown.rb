class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.11.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.11.1/touchdown-darwin-arm64.tar.gz"
      sha256 "235f067e48d0f5a2ea811c84a0e92f8fe8d08828a7174ae2c30f3824d899b86f"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.11.1/touchdown-darwin-x64.tar.gz"
      sha256 "de83679c6bce3086cf26479b605fb804622d06c060227089d418908ba8bae84d"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.11.1/touchdown-linux-arm64.tar.gz"
      sha256 "c394fff080cd0cd1e6e7d7159d1c456650f910bef7319ccaf580336e8f9b2ca6"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.11.1/touchdown-linux-x64.tar.gz"
      sha256 "fddc05bbc938b96733c9e288dd87bf7dbb95caba6b6ef26cac4cc6b689a783d2"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
