class Cleancodeshit < Formula
  desc "Interactive cleanup for AI coding agent and developer caches"
  homepage "https://github.com/bankerneel/cleancodeshit"
  url "https://github.com/bankerneel/cleancodeshit/archive/refs/tags/v1.5.0.tar.gz"
  sha256 "893d95e163240d5e3639b78ea69e9025f7c66d9084ea36b5badfcde6dfd37513"
  license "MIT"
  # The release workflow adds the bottle block to the tap copy of this
  # formula after the release is published. See README.md in this folder.

  def install
    bin.install "cleancodeshit"
    bin.install_symlink "cleancodeshit" => "ccsh"
  end

  test do
    assert_match "cleancodeshit 1.5.0", shell_output("#{bin}/cleancodeshit --version")
    assert_match "cleancodeshit #{version}", shell_output("#{bin}/ccsh --version")
    assert_equal "cleancodeshit", (bin/"ccsh").readlink.to_s
  end
end
