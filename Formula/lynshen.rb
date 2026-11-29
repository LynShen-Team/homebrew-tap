# Written by scripts/update_formula.py from https://software.lynshen.org/cli/latest.json
# (.github/workflows/update.yml keeps it current); edits here are overwritten.
class Lynshen < Formula
  desc "Coding agent for the terminal"
  homepage "https://github.com/LynShen-Team/Aogiri-CLI"
  version "0.8.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://software.lynshen.org/cli/0.8.15/lynshen-aarch64-apple-darwin"
      sha256 "f8e78f72a1fc942ef521fedf333acc09914d7882b87d4d17c5361d245d3425ac"
    end
    on_intel do
      url "https://software.lynshen.org/cli/0.8.15/lynshen-x86_64-apple-darwin"
      sha256 "373e6e5fd40a106fc20e70ede6b12af3d43f4d5a9c73e05673a4825e1a3e66ca"
    end
  end

  on_linux do
    on_intel do
      url "https://software.lynshen.org/cli/0.8.15/lynshen-x86_64-unknown-linux-gnu"
      sha256 "485c6a08e0e7157ad37dbcc502ebb247efb595eb71bb677a6770393f5e398f40"
    end
  end

  def install
    bin.install Dir["lynshen-*"].first => "lynshen"
  end

  def caveats
    return unless OS.linux?

    <<~EOS
      lynshen runs shell commands in a bubblewrap sandbox. Install bubblewrap
      with your system's package manager, for example:
        sudo apt install bubblewrap
    EOS
  end

  test do
    assert_equal "lynshen #{version}", shell_output("#{bin}/lynshen --version").strip
  end
end
