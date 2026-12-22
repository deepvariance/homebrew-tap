class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.1.0/touchdown-darwin-arm64.tar.gz"
      sha256 "e55bb2ef20fe3db2c96c81211342ea5d4b4fd4592e12027a47491b64b21fce92"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.1.0/touchdown-darwin-x64.tar.gz"
      sha256 "395e48f9ec4907af3223f4011c18361af8f0663edd9500371736d93a96cd3f7b"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.1.0/touchdown-linux-arm64.tar.gz"
      sha256 "cbd59a9747c51bc5cac3de62d9dd32904c8ea2a80de3bd259604ee3d33682532"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.1.0/touchdown-linux-x64.tar.gz"
      sha256 "6601766e18e83d70d857d08084f3a53dc50878cf386a1dcb9d23c1c9db66aa21"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
