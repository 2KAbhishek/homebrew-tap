class Gitrim < Formula
  desc "Trim accidentally committed or obsolete files from git history"
  homepage "https://github.com/2KAbhishek/gitrim"
  url "https://github.com/2KAbhishek/gitrim/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "2a86aeac0586359b050ba9351846c881badb703fc60ca8b87bb33fb43761700e"
  license "GPL-3.0-or-later"

  def install
    bin.install "gitrim.sh" => "gitrim"
  end

  test do
    ENV["TERM"] = "xterm"
    assert_match "Gitrim - Trim Git Repository", pipe_output("#{bin}/gitrim", "0\n")
  end
end
