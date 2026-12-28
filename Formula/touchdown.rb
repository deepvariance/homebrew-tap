class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.9.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.9.1/touchdown-darwin-arm64.tar.gz"
      sha256 "f5589ea5be9bba65b21d2bffd3c2ea836f570554ccc22b425a0e922be343a321"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.9.1/touchdown-darwin-x64.tar.gz"
      sha256 "517877d2d8d1ced3affaee0105109ebd47333ce650228f40acb1127f37e75dd2"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.9.1/touchdown-linux-arm64.tar.gz"
      sha256 "36d30b33536204b5db737627dbc8093ea5d7b8da678d0a8aca49d9afb35176a4"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.9.1/touchdown-linux-x64.tar.gz"
      sha256 "5220338e6bae036ea0a24fb905b98f2a76ec677335fbd87e3792466e0015d7a3"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
