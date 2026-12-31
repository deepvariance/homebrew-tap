class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.15.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.15.0/touchdown-darwin-arm64.tar.gz"
      sha256 "bbb681fac2a634ae40dbfa2f846bdb5bc7541242781f0bf0c3df066d1fe67400"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.15.0/touchdown-darwin-x64.tar.gz"
      sha256 "c4b2f637d7b9cc1101fbdf194aacdf05facd72bd6712ad9d7adf4edc7a917acb"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.15.0/touchdown-linux-arm64.tar.gz"
      sha256 "ceac27185d321017ad96b12c91fdc9680a2b9736fef33f111364714b74b58808"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.15.0/touchdown-linux-x64.tar.gz"
      sha256 "88518c76d6dfe3b38ac753700088efc16f36bc2dfb84e8cc89c0bb8db35ad143"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
