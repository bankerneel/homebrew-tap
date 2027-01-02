class Wamt < Formula
  desc "Local, read-only token observation layer for T3 Code, Claude Code and Codex"
  homepage "https://github.com/bankerneel/wamt"
  url "https://github.com/bankerneel/wamt/archive/refs/tags/v0.1.4.tar.gz"
  sha256 "f19ec4e47246f43a1379a3bb90e82110007294bb382d506a4b22697e95cc05d8"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release"
    bin.install "target/release/wamt"
  end

  test do
    assert_match "wamt 0.1.4", shell_output("#{bin}/wamt --version")
  end
end
