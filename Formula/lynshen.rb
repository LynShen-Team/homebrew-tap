# Written by scripts/update_formula.py from https://software.lynshen.org/cli/latest.json
# (.github/workflows/update.yml keeps it current); edits here are overwritten.
class Lynshen < Formula
  desc "Coding agent for the terminal"
  homepage "https://github.com/LynShen-Team/Aogiri-CLI"
  version "0.8.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://software.lynshen.org/cli/0.8.18/lynshen-aarch64-apple-darwin"
      sha256 "0258e0a05d86a9e849ac6d4427e46770bfe791ad84181049f444f8f993629854"
    end
    on_intel do
      url "https://software.lynshen.org/cli/0.8.18/lynshen-x86_64-apple-darwin"
      sha256 "97643050cda8527ec3f92b2131303ce82961639c21037b2413cbc36260389cbf"
    end
  end

  on_linux do
    on_intel do
      url "https://software.lynshen.org/cli/0.8.18/lynshen-x86_64-unknown-linux-gnu"
      sha256 "8c72a482f50b602870ff03ad2a8427b76c704be540b19bfba8d7698af814c1b2"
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
