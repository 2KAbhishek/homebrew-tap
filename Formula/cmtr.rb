class Cmtr < Formula
  desc "Quickly commit individual files in git"
  homepage "https://github.com/2KAbhishek/cmtr"
  url "https://github.com/2KAbhishek/cmtr/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "ad8740cb1effb51eef8146add3a6450fd58b3aee90a8fd1dc343cb9ebb432fca"
  license "GPL-3.0-or-later"

  def install
    bin.install "cmtr.sh" => "cmtr"
  end

  test do
    assert_match "Select changed files", shell_output("#{bin}/cmtr -h")
  end
end
