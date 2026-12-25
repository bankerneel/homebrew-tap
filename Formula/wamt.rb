class Wamt < Formula
  desc "Local, read-only token observation layer for T3 Code, Claude Code and Codex"
  homepage "https://github.com/bankerneel/wamt"
  url "https://github.com/bankerneel/wamt/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "f73ddf333ee5bef186c9040eedb20db5f87e8962058ad43bdf1c276ffd17e288"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release"
    bin.install "target/release/wamt"
  end

  test do
    assert_match "wamt 0.1.3", shell_output("#{bin}/wamt --version")
  end
end
