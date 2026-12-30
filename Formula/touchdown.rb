class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.12.0/touchdown-darwin-arm64.tar.gz"
      sha256 "d071bbf481519f29f8a24e8f5a7559413b2a1ed2ba78c2b6aad1f2eed5a1def1"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.12.0/touchdown-darwin-x64.tar.gz"
      sha256 "ecf794046371bc6efb990991e1dac0abe2515d80f588e5197cb2c0855466a01f"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.12.0/touchdown-linux-arm64.tar.gz"
      sha256 "7de3eaa1a3eafef7f26ad7fd883a186c65909775a4780b57353a2586322c42c3"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.12.0/touchdown-linux-x64.tar.gz"
      sha256 "8eeb2266f378394cca8229998a6b8aa7873a2323d567696f9bd2c9c83c705d2b"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
