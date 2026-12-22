class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.1.1/touchdown-darwin-arm64.tar.gz"
      sha256 "28b8109439eb43319f83ab597390b7420c6867169cd249426b936ebc82595250"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.1.1/touchdown-darwin-x64.tar.gz"
      sha256 "6a5971a6d8ffb703368ac6b427b891442a01244d8b618e6d891017a1423b2721"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.1.1/touchdown-linux-arm64.tar.gz"
      sha256 "d16ee44a8fb2de8b4dbdd93d892722da41f65d1bda9dbd0561c4d6adc3d8aab2"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.1.1/touchdown-linux-x64.tar.gz"
      sha256 "bcf9bfc54deca8c2db76714816dfabff9cb05a03bf1b88db0431e3d07cc9ad7d"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
