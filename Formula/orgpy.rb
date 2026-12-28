class Orgpy < Formula
  desc "Organize files into predefined category directories"
  homepage "https://github.com/2KAbhishek/orgpy"
  url "https://github.com/2KAbhishek/orgpy/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "45a65917495edd2e6710fa70e40e172a2a759298f0ee266ca0bc6411fbb71293"
  license "GPL-3.0-or-later"

  depends_on "python@3"

  def install
    inreplace "orgpy.py", "#!/usr/bin/env python3", "#!#{Formula["python@3"].opt_bin}/python3"
    libexec.install "orgpy.py", "orgpy.json"
    bin.install_symlink libexec/"orgpy.py" => "orgpy"
  end

  test do
    assert_match "Organize your digital mess", shell_output("#{bin}/orgpy --help")
    assert_match "orgpy.json", shell_output("#{bin}/orgpy --config-path")
  end
end
