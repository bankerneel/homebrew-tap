class Wamt < Formula
  desc "Local, read-only token observation layer for T3 Code, Claude Code and Codex"
  homepage "https://github.com/bankerneel/wamt"
  url "https://github.com/bankerneel/wamt/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f5abbf3bd9f3ff4096bfcbfb98b90732370623017947eb49a470b4d79f22804e"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release"
    bin.install "target/release/wamt"
  end

  test do
    assert_match "wamt 0.1.0", shell_output("#{bin}/wamt --version")
  end
end
