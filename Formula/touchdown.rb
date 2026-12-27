class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.5.0/touchdown-darwin-arm64.tar.gz"
      sha256 "113ee3fc55bfba1868a1ae796329a561e5f9152102026d1d939e301d142c1403"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.5.0/touchdown-darwin-x64.tar.gz"
      sha256 "857b04f779a7b28c61bbbca2bef9a955183e828022cbce865423ebba172186f6"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.5.0/touchdown-linux-arm64.tar.gz"
      sha256 "7b7fa3a9491735d31508811eae57f9b1d41845ae7e81eead6161781b234088c2"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.5.0/touchdown-linux-x64.tar.gz"
      sha256 "49d61880b98aec34382c0f34f5be13b8e00298907374fcf5227c8f878930431f"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
