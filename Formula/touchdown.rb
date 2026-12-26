class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.4.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.4.2/touchdown-darwin-arm64.tar.gz"
      sha256 "66897223606e861de1c2102c4a9d5abbebfbcb7c7e3cca3eaf7616a124c37b2b"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.4.2/touchdown-darwin-x64.tar.gz"
      sha256 "40d7bfecc5431f201652c533be31a053a425cb079b49ce6963e59d57fa1d7bbe"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.4.2/touchdown-linux-arm64.tar.gz"
      sha256 "00a6264c504df3374a3e7715cffdcb0b18dca3e6dcc367475f0b9b3e49b08220"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.4.2/touchdown-linux-x64.tar.gz"
      sha256 "4b291efb4ed2452b7d7f49b6385c881f5f0f1166d97a83a36950042f9a810a2d"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
