class TmuxTea < Formula
  desc "Interactive tmux session manager"
  homepage "https://github.com/2KAbhishek/tmux-tea"
  url "https://github.com/2KAbhishek/tmux-tea/archive/refs/tags/1.3.tar.gz"
  sha256 "1d39efe475420a04a06c54cbc258c38c117f43dcf1cedcd5e02e7c1d09620ca4"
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
