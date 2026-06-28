class Claudegrep < Formula
  desc "Search Claude Code conversation logs with rich or agent-friendly output"
  homepage "https://github.com/echochamber/claudegrep"
  url "https://github.com/echochamber/claudegrep/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0d00d2e46da173576033c96c2712226b2ecf4f04ca8bbe69ae949fce9bc83255"
  license "Apache-2.0"

  depends_on "python@3.13"
  depends_on "ripgrep" # optional at runtime (grep/Python fallback), but fastest

  def install
    bin.install "claudegrep"
    # The script is stdlib-only; pin its shebang to the brewed Python.
    inreplace bin/"claudegrep",
              "#!/usr/bin/env python3",
              "#!#{Formula["python@3.13"].opt_bin}/python3.13"
  end

  test do
    assert_match "claudegrep", shell_output("#{bin}/claudegrep --help")
  end
end
