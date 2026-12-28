class Btok < Formula
  desc "Context-aware LOC and LLM token counter"
  homepage "https://github.com/2KAbhishek/btok"
  version "0.1.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/2KAbhishek/btok/releases/download/v0.1.0/btok-macos-arm64.tar.gz"
      sha256 "002234e56a8cffd22d53ad5837a67751139d6d34aa7f56caa3fd81d054333ce7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2KAbhishek/btok/releases/download/v0.1.0/btok-linux-arm64.tar.gz"
      sha256 "4778ac9782c737e772d494266843110c6f6168643388b63d235d61626379629b"
    end
    on_intel do
      url "https://github.com/2KAbhishek/btok/releases/download/v0.1.0/btok-linux-x86_64.tar.gz"
      sha256 "1d2c4410b3502f340c660b40f3e35fbcf84d03fceb1ecb361c6f7e5aba8a2168"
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
