# Written by scripts/update_formula.py from https://software.lynshen.org/cli/latest.json
# (.github/workflows/update.yml keeps it current); edits here are overwritten.
class Lynshen < Formula
  desc "Coding agent for the terminal"
  homepage "https://github.com/LynShen-Team/Aogiri-CLI"
  version "0.8.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://software.lynshen.org/cli/0.8.17/lynshen-aarch64-apple-darwin"
      sha256 "9a169ca7bfed11ace5bf1d6747cd3ed6783328f111d85ebbb3ddb3a4fa1cd5d3"
    end
    on_intel do
      url "https://software.lynshen.org/cli/0.8.17/lynshen-x86_64-apple-darwin"
      sha256 "6fcfdeab2fe7387ee3ad31b9d3e14eb57c4472c2d63160b04e43609d77bdc225"
    end
  end

  on_linux do
    on_intel do
      url "https://software.lynshen.org/cli/0.8.17/lynshen-x86_64-unknown-linux-gnu"
      sha256 "39c3997644662b762c42aba87ae16db0ac41b0fab7e0285062327af99d57e3d2"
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
