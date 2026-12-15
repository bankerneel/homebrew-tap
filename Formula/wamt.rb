class Wamt < Formula
  desc "Local, read-only token observation layer for T3 Code, Claude Code and Codex"
  homepage "https://github.com/bankerneel/wamt"
  url "https://github.com/bankerneel/wamt/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "159485db40b1927ca6279a581f1a043db4c9d078daeef4c1866497eba18e59cc"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release"
    bin.install "target/release/wamt"
  end

  test do
    assert_match "wamt 0.1.2", shell_output("#{bin}/wamt --version")
  end
end
