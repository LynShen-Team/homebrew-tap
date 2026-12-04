# Written by scripts/update_formula.py from https://software.lynshen.org/cli/latest.json
# (.github/workflows/update.yml keeps it current); edits here are overwritten.
class Lynshen < Formula
  desc "Coding agent for the terminal"
  homepage "https://github.com/LynShen-Team/Aogiri-CLI"
  version "0.8.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://software.lynshen.org/cli/0.8.16/lynshen-aarch64-apple-darwin"
      sha256 "911f4778588b5afad94efa23d8ac9c5a396135ecdd4920ae34746a73b20c4615"
    end
    on_intel do
      url "https://software.lynshen.org/cli/0.8.16/lynshen-x86_64-apple-darwin"
      sha256 "a99c0f5e638720237572ff9d1c81a56923fdf3bb7320b046f64ce6264686b5bd"
    end
  end

  on_linux do
    on_intel do
      url "https://software.lynshen.org/cli/0.8.16/lynshen-x86_64-unknown-linux-gnu"
      sha256 "9ca18f0d751d44cd26983ca7601f23623d0d66db92fa31ac4077f68e475c55fa"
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
