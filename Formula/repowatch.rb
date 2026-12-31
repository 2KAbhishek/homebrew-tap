class Repowatch < Formula
  desc "Interactive multi-repository dashboard and lazygit launcher"
  homepage "https://github.com/2KAbhishek/repowatch"
  url "https://github.com/2KAbhishek/repowatch/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "716a461dde31d5b21f24432378b36340a498c9ff8882fa0007d85689bdd36ecd"
  license "GPL-3.0-or-later"

  depends_on "fzf"
  depends_on "lazygit"

  on_macos do
    depends_on "bash"
  end

  def install
    inreplace "repowatch.sh" do |s|
      s.gsub! "#!/usr/bin/env bash", "#!#{Formula["bash"].opt_bin}/bash" if OS.mac?
      s.gsub! "/usr/share/repowatch/repowatch.conf.example", pkgshare/"repowatch.conf.example"
    end
    bin.install "repowatch.sh" => "repowatch"
    pkgshare.install "repowatch.conf.example"
  end

  def caveats
    <<~EOS
      Sample configuration is installed at:
        #{opt_pkgshare}/repowatch.conf.example
    EOS
  end

  test do
    assert_match "Usage: repowatch", shell_output("#{bin}/repowatch --help")
  end
end
