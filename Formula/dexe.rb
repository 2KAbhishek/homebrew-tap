class Dexe < Formula
  desc "Fuzzy executable, alias, and function launcher"
  homepage "https://github.com/2KAbhishek/dexe"
  url "https://github.com/2KAbhishek/dexe/archive/refs/tags/1.2.tar.gz"
  sha256 "a41eceb51466a07491c99176f37f0cb32595e3cfde2cf329cdac87a8a960ca36"
  license "GPL-3.0-or-later"

  depends_on "fzf"

  def install
    inreplace "dexe.sh",
              "    ensure_interactive_shell \"$@\"\n    if [[ \"$1\" == \"-h\" || \"$1\" == \"--help\" ]]; then\n        display_help\n        exit 0\n    fi",
              "    if [[ \"$1\" == \"-h\" || \"$1\" == \"--help\" ]]; then\n        display_help\n        exit 0\n    fi\n    ensure_interactive_shell \"$@\""
    bin.install "dexe.sh" => "dexe"
  end

  test do
    assert_match "Usage: dexe", shell_output("#{bin}/dexe --help")
  end
end
