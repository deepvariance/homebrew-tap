class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.10.0/touchdown-darwin-arm64.tar.gz"
      sha256 "88107787ee207755da3d4b6051cd888c6a05e3ab26e9f792a49d4c01954f9900"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.10.0/touchdown-darwin-x64.tar.gz"
      sha256 "4cc3864a3ef2fefd3a4af676b1a97585ab7c6d22dcb6516e877a5f23993f8aba"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.10.0/touchdown-linux-arm64.tar.gz"
      sha256 "14d7dad6c5fed85b57e2c434bb4bca599416cd1a208a0325728345af33f30f7b"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.10.0/touchdown-linux-x64.tar.gz"
      sha256 "a5406f9cbbba737749cf5b1c8532b545d8505470b6a8485323b1d3822782c563"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
