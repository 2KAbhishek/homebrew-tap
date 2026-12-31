class Tdo < Formula
  desc "Fast and simple CLI note taking"
  homepage "https://github.com/2KAbhishek/tdo"
  url "https://github.com/2KAbhishek/tdo/archive/refs/tags/2.3.tar.gz"
  sha256 "1d446eb594bec7a4e8c22e1bdf36f48c129f3c88156cd3be4afe85468e9a3f2b"
  license "GPL-3.0-or-later"

  depends_on "fzf"
  depends_on "ripgrep"

  on_macos do
    depends_on "coreutils"
  end

  def install
    bin.install "tdo.sh" => "tdo"
    pkgshare.install "templates"
    cp "completions/tdo_completion.sh", pkgshare/"tdo_completion.sh"
    bash_completion.install "completions/tdo_completion.sh" => "tdo"
    fish_completion.install "completions/tdo_completion.fish" => "tdo.fish"
  end

  def caveats
    <<~EOS
      Set NOTES_DIR in your shell configuration before running tdo:
        export NOTES_DIR="$HOME/Projects/notes"

      Starter templates are available at:
        #{opt_pkgshare}/templates

      Copy them into your notes directory if you don't already have templates:
        mkdir -p "$NOTES_DIR/templates" && cp -n "#{opt_pkgshare}/templates/"* "$NOTES_DIR/templates/"

      Optional dependency for syntax-highlighted previews:
        brew install bat

      Bash and fish completions are installed automatically.
      For zsh (with tdo >2.2), source the completion script in your ~/.zshrc:
        source "#{opt_pkgshare}/tdo_completion.sh"
    EOS
  end

  test do
    notes = testpath/"notes"
    (notes/"todos").mkpath
    (notes/"todos/sample.md").write("- [ ] Test todo\n- [x] Done todo\n")
    ENV["NOTES_DIR"] = notes

    assert_match "Usage: tdo", shell_output("#{bin}/tdo --help")
    assert_equal "1\n", shell_output("#{bin}/tdo --pending")
  end
end
