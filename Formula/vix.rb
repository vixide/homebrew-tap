class Vix < Formula
  desc "Vix IDE: a visual integrated development environment that is TUI, friendly, featureful, high-speed, and high-security."
  homepage "https://vixide.github.io/"
  version "3.5.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vixide/vix/releases/download/3.5.1/vix-tui-aarch64-apple-darwin.tar.xz"
      sha256 "673fa6b4598c8fb385dd1812cdde72db44c517670df02a1e39927f2340da3066"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vixide/vix/releases/download/3.5.1/vix-tui-x86_64-apple-darwin.tar.xz"
      sha256 "d22e0eca615d6799b88d81aa40f44499eb3ae74d4cc3a7827495b25e4948807f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vixide/vix/releases/download/3.5.1/vix-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "91f36ced7656e96962990fa89c6c3cce23d75e86bf03532893f869b94bb4ad91"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vixide/vix/releases/download/3.5.1/vix-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "46fb0d99e2eca21f144c4d3772635e51eaea066840c2260c36afdde649b6c0ce"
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
