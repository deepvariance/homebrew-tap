class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.13.0/touchdown-darwin-arm64.tar.gz"
      sha256 "ea10bc875ffde52288b4157758a21eec5efe0db38a53cf37fc20e0939cdffe5e"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.13.0/touchdown-darwin-x64.tar.gz"
      sha256 "3868f6272790a0b6fba0586b548aca82918bea2a888e49612d1c6eb1decf6707"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.13.0/touchdown-linux-arm64.tar.gz"
      sha256 "4d27e48ab29e5417b492e1ac43180be1cee0304c2ca7a5c0caea03b5cf079a12"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.13.0/touchdown-linux-x64.tar.gz"
      sha256 "e558ec0b8bfa87b38d15212737c8ea5c1a84581cbd9bee375d8eacb449a3c7d5"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
