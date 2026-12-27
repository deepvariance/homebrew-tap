class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.6.0/touchdown-darwin-arm64.tar.gz"
      sha256 "a26848f9cfd578703c02ae9e4eba7882e8b529b1d8065f105d0315b3b701bf95"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.6.0/touchdown-darwin-x64.tar.gz"
      sha256 "287410be6224e51549566775f1f0734469789c3bad67600c8f4f91ad1459afaa"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.6.0/touchdown-linux-arm64.tar.gz"
      sha256 "d70676abd68d9777ab44f49127d83b6600c20759a031dc6252d193c5ff2a1d79"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.6.0/touchdown-linux-x64.tar.gz"
      sha256 "4d6560c3a9a412d9f5f392e625f7a05d8f51d4462d6d6825cbf0cacc1d29c0fd"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
