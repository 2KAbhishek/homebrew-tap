class Ghpm < Formula
  desc "Batch GitHub repository project manager"
  homepage "https://github.com/2KAbhishek/ghpm"
  url "https://github.com/2KAbhishek/ghpm/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "7f5e3aba12288d0e1369bd2bd26ea29c2546fae3d5baa14000c8d6a136cb5254"
  license "GPL-3.0-or-later"

  depends_on "gh"
  depends_on "jq"

  uses_from_macos "curl"

  def install
    bin.install "ghpm.sh" => "ghpm"
  end

  test do
    assert_match "ghpm - GitHub Project Manager", pipe_output("#{bin}/ghpm", "0\n")
  end
end
