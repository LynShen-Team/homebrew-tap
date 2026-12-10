# Written by scripts/update_formula.py from https://software.lynshen.org/cli/latest.json
# (.github/workflows/update.yml keeps it current); edits here are overwritten.
class Lynshen < Formula
  desc "Coding agent for the terminal"
  homepage "https://github.com/LynShen-Team/Aogiri-CLI"
  version "0.8.19"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://software.lynshen.org/cli/0.8.19/lynshen-aarch64-apple-darwin"
      sha256 "70778aa1d3111e6c9d39b7e9e19570469b518fc27ee89a647065ba34198e3acc"
    end
    on_intel do
      url "https://software.lynshen.org/cli/0.8.19/lynshen-x86_64-apple-darwin"
      sha256 "1194e591c1478efdddfb25813a1d265d476e982e6e2df5f36bb58e19b1465713"
    end
  end

  on_linux do
    on_intel do
      url "https://software.lynshen.org/cli/0.8.19/lynshen-x86_64-unknown-linux-gnu"
      sha256 "74235edfedb9c471a5297d90476443a056123fa1031eb2cd611dbdd67f308d9e"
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
