class Wamt < Formula
  desc "Local, read-only token observation layer for T3 Code, Claude Code and Codex"
  homepage "https://github.com/bankerneel/wamt"
  url "https://github.com/bankerneel/wamt/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "43aa77b36f332ed7d804722a08e5384699bc15a9ee3a12e49f7bb5c1c171509e"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release"
    bin.install "target/release/wamt"
  end

  test do
    assert_match "wamt 0.1.1", shell_output("#{bin}/wamt --version")
  end
end
