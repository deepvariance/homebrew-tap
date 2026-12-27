class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.7.0/touchdown-darwin-arm64.tar.gz"
      sha256 "39fcd2a6c6bd9d0270a9f15e8595e78a6ffeb71f856438847ce6034de1d1daa4"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.7.0/touchdown-darwin-x64.tar.gz"
      sha256 "6242d36f568db3e5f4f3082ecb19dddbfe78e5aebcf5e530dcf548ccad606949"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.7.0/touchdown-linux-arm64.tar.gz"
      sha256 "01c348124e60c7d05ae7eb5fa86bb0dd57ea4cc5ba0e9efd902de9a1080ece76"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.7.0/touchdown-linux-x64.tar.gz"
      sha256 "e4112d6484708a6cf68b2918e798418cba49b93a4e5bc7bcb26fd19bfb0906bf"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
