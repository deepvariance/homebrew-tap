class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.9.0/touchdown-darwin-arm64.tar.gz"
      sha256 "498afcdba800d18d7f9791aebff2ae2386b039034516ee5abd39a6466593a8ce"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.9.0/touchdown-darwin-x64.tar.gz"
      sha256 "f8a2b9d8b3ca4c5a4c50fa4d95377570473c95e22b116688ee57385a1f5b25b2"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.9.0/touchdown-linux-arm64.tar.gz"
      sha256 "8dc54e40df31879e0013d4a51f59f1a712f7272a32b388bf3d859ba853ab817b"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.9.0/touchdown-linux-x64.tar.gz"
      sha256 "15721d64fafd3db5329a8781b364d8fb5f99dc5742839f920ab8ec44f215ddcc"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
