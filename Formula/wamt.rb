class Wamt < Formula
  desc "Local, read-only token observation layer for T3 Code, Claude Code and Codex"
  homepage "https://github.com/bankerneel/wamt"
  url "https://github.com/bankerneel/wamt/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "43aa77b36f332ed7d804722a08e5384699bc15a9ee3a12e49f7bb5c1c171509e"
  license "MIT"

  bottle do
    root_url "https://github.com/bankerneel/wamt/releases/download/v0.1.1"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "5f4499b3af7d8551424cb344ded8f70f5607e6e732cad4e62abb61bc3f0cf21a"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release"
    bin.install "target/release/wamt"
  end

  test do
    assert_match "wamt 0.1.1", shell_output("#{bin}/wamt --version")
  end
end
