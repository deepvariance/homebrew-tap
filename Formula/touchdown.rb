class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.3.0/touchdown-darwin-arm64.tar.gz"
      sha256 "deb6c8795f38291b06c74c2c97db0d018f8f786574a7ebfcb03c43bfbdeb74e9"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.3.0/touchdown-darwin-x64.tar.gz"
      sha256 "755cf41bf005a2c7bdca8f3b4466a0fa6660ea3006ba2302a62ca58a14e20002"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.3.0/touchdown-linux-arm64.tar.gz"
      sha256 "5e5cf2af1907c731dec9d681c8cf3a8311ff8daeea4fc17ce37ed4c379e156e3"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.3.0/touchdown-linux-x64.tar.gz"
      sha256 "6b8661556e7e1c2d5324cd5182be713c8895629c3bcabd1cdd329fbbfa3bb1cf"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
