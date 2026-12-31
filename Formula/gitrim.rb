class Gitrim < Formula
  desc "Trim accidentally committed or obsolete files from git history"
  homepage "https://github.com/2KAbhishek/gitrim"
  url "https://github.com/2KAbhishek/gitrim/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "960f1b747afae8ec60d92571a42e4e41999c8db1cc55edf98ef11a33a3f15048"
  license "GPL-3.0-or-later"

  def install
    bin.install "gitrim.sh" => "gitrim"
  end

  test do
    ENV["TERM"] = "xterm"
    assert_match "Gitrim - Trim Git Repository", pipe_output("#{bin}/gitrim", "0\n")
  end
end
