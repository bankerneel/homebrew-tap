class Cleancodeshit < Formula
  desc "Interactive cleanup for AI coding agent and developer caches"
  homepage "https://github.com/bankerneel/cleancodeshit"
  url "https://github.com/bankerneel/cleancodeshit/archive/refs/tags/v1.4.1.tar.gz"
  sha256 "da073ade187c5e2b7681a6a5d3f696a3b0be76a6cb0a9668fce5ccc7fba7f6b9"
  license "MIT"
  # The release workflow adds the bottle block to the tap copy of this
  # formula after the release is published. See README.md in this folder.

  def install
    bin.install "cleancodeshit"
    bin.install_symlink "cleancodeshit" => "ccsh"
  end

  test do
    assert_match "cleancodeshit 1.4.1", shell_output("#{bin}/cleancodeshit --version")
    assert_match "cleancodeshit #{version}", shell_output("#{bin}/ccsh --version")
    assert_equal "cleancodeshit", (bin/"ccsh").readlink.to_s
  end
end
