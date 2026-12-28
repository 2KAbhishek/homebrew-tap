class Mkrepo < Formula
  desc "Create ready-to-go GitHub repositories from the CLI"
  homepage "https://github.com/2KAbhishek/mkrepo"
  url "https://github.com/2KAbhishek/mkrepo/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "172b0539e3c47e7311ccdc095716f6cc9215fb392e006260262ce13ac0b45cfe"
  license "GPL-3.0-or-later"

  depends_on "gh"

  def install
    inreplace "mkrepo.sh",
              'sed -i "s/$templateName/$repoName/g" README.md',
              'sed "s/$templateName/$repoName/g" README.md > README.md.tmp && mv README.md.tmp README.md'
    bin.install "mkrepo.sh" => "mkrepo"
  end

  test do
    assert_match "Usage: mkrepo", shell_output("#{bin}/mkrepo --help")
  end
end
