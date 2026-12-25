class Wamt < Formula
  desc "Local, read-only token observation layer for T3 Code, Claude Code and Codex"
  homepage "https://github.com/bankerneel/wamt"
  url "https://github.com/bankerneel/wamt/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "f73ddf333ee5bef186c9040eedb20db5f87e8962058ad43bdf1c276ffd17e288"
  license "MIT"

  bottle do
    root_url "https://github.com/bankerneel/wamt/releases/download/v0.1.3"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "947991cbfd7e5a243d82604307443aa5f9261888d05c019c0cb972c442c35b9a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "4c0a6fb62edee8c24f23c6077f731c93fb0150df449fb11c6a2217193dc66134"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "198bbeef179f86dc84ffb33cc8c13191791bfd4beae1c2b77816a2e02ee12251"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release"
    bin.install "target/release/wamt"
  end

  test do
    assert_match "wamt 0.1.3", shell_output("#{bin}/wamt --version")
  end
end
