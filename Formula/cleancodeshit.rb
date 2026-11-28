class Cleancodeshit < Formula
  desc "Interactive cleanup for AI coding agent and developer caches"
  homepage "https://github.com/bankerneel/cleancodeshit"
  url "https://github.com/bankerneel/cleancodeshit/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "cc47bc70cf3750b063d4d26256b0d57c07783daebc3d221e53e7b4ccb5e3b6c2"
  license "MIT"

  def install
    bin.install "cleancodeshit"
  end

  test do
    assert_match "cleancodeshit 1.2.0", shell_output("#{bin}/cleancodeshit --version")
  end
end
