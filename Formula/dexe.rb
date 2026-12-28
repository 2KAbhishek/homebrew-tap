class Dexe < Formula
  desc "Fuzzy executable, alias, and function launcher"
  homepage "https://github.com/2KAbhishek/dexe"
  url "https://github.com/2KAbhishek/dexe/archive/refs/tags/1.1.tar.gz"
  sha256 "5d9402c3c5c3381340a1819e9a6cfceff332c613d0b37a59b099dd5021fe03c9"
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
