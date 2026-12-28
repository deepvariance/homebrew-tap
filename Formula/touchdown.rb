class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.7.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.7.1/touchdown-darwin-arm64.tar.gz"
      sha256 "38b3555a9bfa1553af0c1c5d130de36fb895bc6c8d22c8e527faf1b4b5a98336"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.7.1/touchdown-darwin-x64.tar.gz"
      sha256 "721301e4c2bdc8b5efeace1f6503db2dcf2a76cb1e5f34f028982ceb0844967c"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.7.1/touchdown-linux-arm64.tar.gz"
      sha256 "5f8181cc15a7cb2489b61dff6596e05c116d9f97d75bc147644d6a301ca84f70"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.7.1/touchdown-linux-x64.tar.gz"
      sha256 "fd880e58c78953400cd56b6d05bebfb9bc35c2308f88a190e67930af447121d0"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
