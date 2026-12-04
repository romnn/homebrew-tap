# typed: false
# frozen_string_literal: true

# tmux from the romnn/tmux fork, which fixes copy mode being drawn over by programs that use
# synchronized output, such as Claude Code.
# The fork branch is upstream master plus that fix; drop this formula for homebrew/core's tmux once
# upstream has the fix.
# It builds tmux the way homebrew/core's formula does, whose HEAD source cannot point at a fork.
class Tmux < Formula
  desc "Terminal multiplexer"
  homepage "https://github.com/romnn/tmux"
  license "ISC"
  head "https://github.com/romnn/tmux.git", branch: "fix-copy-mode-sync-flush"

  depends_on "autoconf" => :build
  depends_on "automake" => :build
  depends_on "libtool" => :build
  depends_on "pkgconf" => :build
  depends_on "libevent"
  depends_on "ncurses"
  depends_on "utf8proc"

  uses_from_macos "bison" => :build

  on_macos do
    depends_on "jemalloc"
  end

  def install
    system "sh", "autogen.sh"

    args = %W[
      --enable-sixel
      --sysconfdir=#{etc}
      --enable-utf8proc
    ]

    # Tools linked against macOS's old ncurses do not know tmux-256color, which tmux would otherwise
    # default TERM to: https://github.com/Homebrew/homebrew-core/issues/102748.
    args << "--with-TERM=screen-256color" if OS.mac? && MacOS.version < :sonoma

    system "./configure", *args, *std_configure_args
    system "make", "install"
  end

  test do
    assert_match "tmux", shell_output("#{bin}/tmux -V")
  end
end
