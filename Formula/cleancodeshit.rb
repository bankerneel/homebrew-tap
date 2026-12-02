class Cleancodeshit < Formula
  desc "Interactive cleanup for AI coding agent and developer caches"
  homepage "https://github.com/bankerneel/cleancodeshit"
  url "https://github.com/bankerneel/cleancodeshit/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "2ec49deb7fb3366c747bcaea541faf05732d49d4a3399e9ce66a7111a960da30"
  license "MIT"

  def install
    bin.install "cleancodeshit"
  end

  test do
    assert_match "cleancodeshit 1.3.0", shell_output("#{bin}/cleancodeshit --version")
  end
end
