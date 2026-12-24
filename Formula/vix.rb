class Vix < Formula
  desc "Vix IDE: a visual integrated development environment that is TUI, friendly, featureful, high-speed, and high-security."
  homepage "https://vixide.github.io/"
  version "3.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vixide/vix/releases/download/3.5.0/vix-tui-aarch64-apple-darwin.tar.xz"
      sha256 "d12b6168638164b90b0afe4d801c3667ee8d73bb59358a18d8ec16b074b105d6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vixide/vix/releases/download/3.5.0/vix-tui-x86_64-apple-darwin.tar.xz"
      sha256 "6583d2f5503f49985b7573b62d29ff7d2c02c0a9702bd8f931ddf10c0331aa48"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vixide/vix/releases/download/3.5.0/vix-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bcad2c1b2b4e742c7665b6e0d6b2d7003bf69845ca1e3a7a27ae7a235f22f8fb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vixide/vix/releases/download/3.5.0/vix-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9b1b9755d3757a95be8dd627969bc659ca33c8c77d83d6710e887cbfa41b0b7a"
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
