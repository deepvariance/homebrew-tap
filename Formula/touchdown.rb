class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.4.0/touchdown-darwin-arm64.tar.gz"
      sha256 "d9a165ad7bf2f584e188ea15453eb8d71395713e197f9c890c3c4b54b49041ae"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.4.0/touchdown-darwin-x64.tar.gz"
      sha256 "98798590221e40714096d5cee8568ff98c2ef52422345e57aa226cfe87c93e85"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.4.0/touchdown-linux-arm64.tar.gz"
      sha256 "20f1427c6bf0b2375112018f6915b7c9087a3880eb58dba09e4afd3049571547"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.4.0/touchdown-linux-x64.tar.gz"
      sha256 "e55633fd6eca20f8e2df85f7fa635bfd866e701b2fbe794da9786d4c50aec535"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
