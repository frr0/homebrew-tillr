class Tillr < Formula
  desc "tillr: daemon, desktop client and terminal UI for supervising coding agents"
  homepage "https://github.com/frr0/tillr"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/frr0/tillr/releases/download/v0.3.0/tillr-aarch64-apple-darwin.tar.xz"
      sha256 "41eaa5aea2ced9e6e6d1e27db65baed099dbcd5c63ae068da76782f22a80abe2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr0/tillr/releases/download/v0.3.0/tillr-x86_64-apple-darwin.tar.xz"
      sha256 "734a3a1c3cab9384ef36c7c2b224319d5aea9f485dbdcfc8f321450654e089c8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/frr0/tillr/releases/download/v0.3.0/tillr-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2c942493b12ac6e4c7ec140307e7ed70a670fc8c5a00038ffead91064c5a169c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr0/tillr/releases/download/v0.3.0/tillr-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1adce8be7a8f9e63263c7cf81055e3d08c5d724aae55154941d26a0939c0237f"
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
