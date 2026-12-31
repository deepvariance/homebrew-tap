class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.16.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.16.0/touchdown-darwin-arm64.tar.gz"
      sha256 "cba5371d64ea5050583bd8037b6f64dae7421667f8e2919512c559031888d0de"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.16.0/touchdown-darwin-x64.tar.gz"
      sha256 "c280b5ca605d38201acb6d4e409d62e8a555924895c7cf06887badecd46a8556"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.16.0/touchdown-linux-arm64.tar.gz"
      sha256 "6a2f57572b6444a8cd5d562d6e27bf5a021a3c96801795fb25c330156f6cd684"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.16.0/touchdown-linux-x64.tar.gz"
      sha256 "c4929505f4fe6bff82ab29189b88452de474dfd5952604153e35f1483323b3cf"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
