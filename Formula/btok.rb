class Btok < Formula
  desc "Context-aware LOC and LLM token counter"
  homepage "https://github.com/2KAbhishek/btok"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/2KAbhishek/btok/releases/download/v0.3.0/btok-macos-arm64.tar.gz"
      sha256 "01a4a643b4eb7aa5e07afcaadd2714df9ad351fb5c954e72623843bf141aaa40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2KAbhishek/btok/releases/download/v0.3.0/btok-linux-arm64.tar.gz"
      sha256 "86d2a25f745d4f7323721a561a58f137645fb16c37992ac503bbfeb1e6185343"
    end
    on_intel do
      url "https://github.com/2KAbhishek/btok/releases/download/v0.3.0/btok-linux-x86_64.tar.gz"
      sha256 "ba1a0cd0de03aeb401b7bd6377b93f0bae022b4c84e6552568c86b8f6fb63dab"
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
