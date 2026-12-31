class Cmtr < Formula
  desc "Quickly commit individual files in git"
  homepage "https://github.com/2KAbhishek/cmtr"
  url "https://github.com/2KAbhishek/cmtr/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "5f4b1eff134d3f98832430997cd7ffa656a982a47873a3e916c3907553db6589"
  license "GPL-3.0-or-later"

  def install
    bin.install "cmtr.sh" => "cmtr"
  end

  test do
    assert_match "Quickly commit files in git", shell_output("#{bin}/cmtr -h")
  end
end
