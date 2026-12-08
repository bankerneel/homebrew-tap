class Cleancodeshit < Formula
  desc "Interactive cleanup for AI coding agent and developer caches"
  homepage "https://github.com/bankerneel/cleancodeshit"
  url "https://github.com/bankerneel/cleancodeshit/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "c9577d02dec56b88936da10d83b9c548810a8cba04df5faf06f143024812e233"
  license "MIT"

  def install
    bin.install "cleancodeshit"
    bin.install_symlink "cleancodeshit" => "ccsh"
  end

  test do
    assert_match "cleancodeshit 1.4.0", shell_output("#{bin}/cleancodeshit --version")
    assert_match "cleancodeshit #{version}", shell_output("#{bin}/ccsh --version")
    assert_equal "cleancodeshit", (bin/"ccsh").readlink.to_s
  end
end
