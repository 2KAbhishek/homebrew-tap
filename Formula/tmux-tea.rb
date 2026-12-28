class TmuxTea < Formula
  desc "Interactive tmux session manager"
  homepage "https://github.com/2KAbhishek/tmux-tea"
  url "https://github.com/2KAbhishek/tmux-tea/archive/refs/tags/1.2.tar.gz"
  sha256 "add4a8aa1c9fc83d653a9d8b80f003b55f42c9f93073273b739a0f54c183cc07"
  license "GPL-3.0-or-later"

  depends_on "fd"
  depends_on "fzf"
  depends_on "tmux"
  depends_on "zoxide"

  on_macos do
    depends_on "bash"
  end

  def install
    inreplace "bin/tea.sh", "#!/usr/bin/env bash", "#!#{Formula["bash"].opt_bin}/bash" if OS.mac?
    bin.install "bin/tea.sh" => "tea"
  end

  def caveats
    <<~EOS
      Optional enhancements:
        brew install eza tmuxinator
        brew install 2KAbhishek/tap/repowatch
    EOS
  end

  test do
    assert_match "USAGE:", shell_output("#{bin}/tea --help")
  end
end
