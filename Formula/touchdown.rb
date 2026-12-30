class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.11.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.11.2/touchdown-darwin-arm64.tar.gz"
      sha256 "67d079df1420a602ee7fad0b97a364595e146b7d0f5a12fe497b13fe025eeada"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.11.2/touchdown-darwin-x64.tar.gz"
      sha256 "fdd8655568cf4889d61ccebd7ceddb0467228691d9eb8760dc19081f9a408a76"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.11.2/touchdown-linux-arm64.tar.gz"
      sha256 "f1e400cee0d1e0652592dd8d32d288985e99d03d4cb3ae3addfa4449765b74ec"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.11.2/touchdown-linux-x64.tar.gz"
      sha256 "c9a082e955a03759990a27e061bed6f939d6140134be33d58a132670bae7b98a"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
