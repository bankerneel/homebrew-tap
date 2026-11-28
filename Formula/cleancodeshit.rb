class Cleancodeshit < Formula
  desc "Interactive cleanup for AI coding agent and developer caches"
  homepage "https://github.com/bankerneel/cleancodeshit"
  url "https://github.com/bankerneel/cleancodeshit/archive/refs/tags/v1.2.1.tar.gz"
  sha256 "8a665c06c5c1e4a769f643802b17bd6903b4c673488faf58b57e29164a314933"
  license "MIT"

  def install
    bin.install "cleancodeshit"
  end

  test do
    assert_match "cleancodeshit 1.2.1", shell_output("#{bin}/cleancodeshit --version")
  end
end
