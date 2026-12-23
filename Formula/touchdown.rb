class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.3.1/touchdown-darwin-arm64.tar.gz"
      sha256 "b5ee496c84ba7e7d2fc89dca0b38e21d268d442d91a1cf33fbf2e861145a037c"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.3.1/touchdown-darwin-x64.tar.gz"
      sha256 "189d0cca0b811081ea0470177779cb67d73b8c938e5846423e9540239f9059a9"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.3.1/touchdown-linux-arm64.tar.gz"
      sha256 "6fe0e04276dfaa7f30543610b2176c34275e70543fd6bd988afe9a1f5bc85fe5"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.3.1/touchdown-linux-x64.tar.gz"
      sha256 "471da7f17c9defa021a4aa3b09398af47b1ac4a75e7e87bd055c365f6c791650"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
