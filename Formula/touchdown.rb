class Touchdown < Formula
  desc "Coding agent for your terminal that codes, tests and fixes until it works"
  homepage "https://github.com/deepvariance/touchdown"
  version "0.16.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.16.1/touchdown-darwin-arm64.tar.gz"
      sha256 "a252fc1bdadfdbe795b4c956084a1903c74dccbbbdf31bd689b8ef952d6e1536"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.16.1/touchdown-darwin-x64.tar.gz"
      sha256 "ccba9c31bdf27a113d7f1cf0a1dbc992427904666b7c2a45c05e22ed6febfa70"
    end
  end

  on_linux do
    depends_on "bubblewrap"
    on_arm do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.16.1/touchdown-linux-arm64.tar.gz"
      sha256 "d11c696f7ba80745d46d7f41b2c1319baea17442950b5836ae852e4b6fad16ff"
    end
    on_intel do
      url "https://github.com/deepvariance/touchdown/releases/download/v0.16.1/touchdown-linux-x64.tar.gz"
      sha256 "13d81687fe384c05919c49fc58f90b08fa4be0844468b4f900b735553b07f915"
    end
  end

  def install
    bin.install "touchdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchdown --version")
  end
end
