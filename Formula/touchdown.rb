class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.11.0/touchdown-darwin-arm64.tar.gz"
      sha256 "67a011b2c20294f94ebfbce17eb50b6bcf8618fa49791dd8c5baa7392966a3ed"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.11.0/touchdown-darwin-x64.tar.gz"
      sha256 "56db890e4db18526b08db3bebe8ce40c1c75bc1563a48d41b2c8b18250d470a7"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.11.0/touchdown-linux-arm64.tar.gz"
      sha256 "b5e16e90f955593833acea30a92204bcb5d195f80b4edf04c80449768d0bdd08"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.11.0/touchdown-linux-x64.tar.gz"
      sha256 "6c3c19d4dc55e026f84f4ecbf282f6bb3bb1471371223b030d8670a835a753f6"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
