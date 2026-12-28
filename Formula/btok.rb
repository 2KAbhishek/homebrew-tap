class Btok < Formula
  desc "Context-aware LOC and LLM token counter"
  homepage "https://github.com/2KAbhishek/btok"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/2KAbhishek/btok/releases/download/v0.2.0/btok-macos-arm64.tar.gz"
      sha256 "f4a063a9124c62b60d45b665e6801d0f1ae2de2876379e36dcff62d7b63feb90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2KAbhishek/btok/releases/download/v0.2.0/btok-linux-arm64.tar.gz"
      sha256 "1a4e3f9107c6d77cec298cccc3fce4ec8fab68487dd9c92aec2769f4f1b6d83e"
    end
    on_intel do
      url "https://github.com/2KAbhishek/btok/releases/download/v0.2.0/btok-linux-x86_64.tar.gz"
      sha256 "afa83a13ca2370704486f6bbca3e2861f5d2bccb9edee028c70fd2e06a22975e"
    end
  end

  def install
    bin.install "btok"
    generate_completions_from_executable(bin/"btok", "--completions")
  end

  test do
    (testpath/"hello.py").write("print('hello')\n")
    assert_match "Python", shell_output("#{bin}/btok #{testpath}")
  end
end
