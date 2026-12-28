class GitSync < Formula
  desc "Parallel git repository syncing tool"
  homepage "https://github.com/2KAbhishek/git-sync"
  url "https://github.com/2KAbhishek/git-sync/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "a76e3d8a029e08d99e0ab9942d1239072d2255cb26cd4d45a3083e0b3b05148b"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on "bash"
  end

  def install
    inreplace "git-sync.sh", "#!/usr/bin/env bash", "#!#{Formula["bash"].opt_bin}/bash" if OS.mac?
    bin.install "git-sync.sh" => "git-sync"
  end

  def caveats
    <<~EOS
      Configure repositories to sync in:
        ~/.config/git-sync.conf
    EOS
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/git-sync --help")
  end
end
