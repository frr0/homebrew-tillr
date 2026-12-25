class Tillr < Formula
  desc "tillr: daemon, desktop client and terminal UI for supervising coding agents"
  homepage "https://github.com/frr0/tillr"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/frr0/tillr/releases/download/v0.2.0/tillr-aarch64-apple-darwin.tar.xz"
      sha256 "d88a69e9379a7e655f682c3701cd60790cd03b4658571a421b0fb2045c0922e4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr0/tillr/releases/download/v0.2.0/tillr-x86_64-apple-darwin.tar.xz"
      sha256 "e9d6caff759f705a3b02801f11494affdf7cda1c7db9856d2a56ea4bbc1d8f75"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/frr0/tillr/releases/download/v0.2.0/tillr-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "dd02d6f5bfaef61a48a342686862b7fe4551cb7faaeca16e3a8fbd9d9bd13cb1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr0/tillr/releases/download/v0.2.0/tillr-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d975bf93dcf4efd08a30797cb5d31936e3d4bd0d0b3928938e5dd64f5f2c6b07"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "tillr", "lazytillr", "tillr-daemon", "tillr-pty"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "tillr", "lazytillr", "tillr-daemon", "tillr-pty"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "tillr", "lazytillr", "tillr-daemon", "tillr-pty"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "tillr", "lazytillr", "tillr-daemon", "tillr-pty"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
