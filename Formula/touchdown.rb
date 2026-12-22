class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.2.0/touchdown-darwin-arm64.tar.gz"
      sha256 "64a1cf5cf9a451b02235cda3e03f3ea796e3be8014c701d34c64e2b4a071c03d"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.2.0/touchdown-darwin-x64.tar.gz"
      sha256 "d31596e7129cc2d9ddc529c3b71e9ed80046042d2ca3e4892a3bd8831e9303ad"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.2.0/touchdown-linux-arm64.tar.gz"
      sha256 "1f59fde26a345deda9671976c4320829a94ec100762eb0da7a6ed12219ee051d"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.2.0/touchdown-linux-x64.tar.gz"
      sha256 "60eaca58c17f6c5be48816ca2de94aea1e05f84f636c79e00fe6f2d0b15f3fe9"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
