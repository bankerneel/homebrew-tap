class Wamt < Formula
  desc "Local, read-only token observation layer for T3 Code, Claude Code and Codex"
  homepage "https://github.com/bankerneel/wamt"
  url "https://github.com/bankerneel/wamt/archive/refs/tags/v0.1.4.tar.gz"
  sha256 "f19ec4e47246f43a1379a3bb90e82110007294bb382d506a4b22697e95cc05d8"
  license "MIT"

  bottle do
    root_url "https://github.com/bankerneel/wamt/releases/download/v0.1.4"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "3a55d5a34b0a5adbdbfbb14511c9b41bb18ecbb608d9c7b068a226261f821156"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "2e69d6b5dfc66a61acc94ad83a9fcfb32e1440e54c5fad28d91783a2d733ab59"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "bf27b05e445f10a911499f8062e52edf3cca10062c4030a44d3637da9a41f0df"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release"
    bin.install "target/release/wamt"
  end

  test do
    assert_match "wamt 0.1.4", shell_output("#{bin}/wamt --version")
  end
end
