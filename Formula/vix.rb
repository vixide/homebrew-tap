class Vix < Formula
  desc "Vix IDE: a visual integrated development environment that is TUI, friendly, featureful, high-speed, and high-security."
  homepage "https://vixide.github.io/"
  version "3.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vixide/vix/releases/download/3.1.0/vix-tui-aarch64-apple-darwin.tar.xz"
      sha256 "b7e5e3bf3c311dcedfc6f123f6c8da2881067bad5323ec3cde0769866ede83fd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vixide/vix/releases/download/3.1.0/vix-tui-x86_64-apple-darwin.tar.xz"
      sha256 "ff703e30a5fc0418b153b6bfaed5e044cb42c99bd4cc2f096203c8b9e23d2f80"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vixide/vix/releases/download/3.1.0/vix-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6f2d0836f7b7460b6a67ac5e25a8870d8bb8ee3d183f7f1bbbd7267dd87cd95c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vixide/vix/releases/download/3.1.0/vix-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4ed3e7a5e77ce1457970690c43c6d09dccf9560618c81bd38039b98e21f7185c"
    end
  end
  license any_of: ["Apache-2.0", "BSD-3-Clause", "MIT", "GPL-3.0-only"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-pc-windows-gnu":            {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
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
      bin.install "vix"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "vix"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "vix"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "vix"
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
