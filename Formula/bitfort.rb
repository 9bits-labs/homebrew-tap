class Bitfort < Formula
  desc "Encrypted project secrets, injected at run time"
  homepage "https://bitfort.dev"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.5.0/bitfort-aarch64-apple-darwin.tar.xz"
      sha256 "61c0e49b3de07cc8aa0bd85234d2c0bdca61e1da54f55c60ddd6fe0ded2fddab"
    end
    if Hardware::CPU.intel?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.5.0/bitfort-x86_64-apple-darwin.tar.xz"
      sha256 "366ea19b51016215e15cb2b8c59299c8b1c82862821ac42e32ee17b08041ecfd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.5.0/bitfort-aarch64-unknown-linux-musl.tar.xz"
      sha256 "5e325c1793b856f3e8b2d3a731736b5ad592982265de6a5bcae6d0a70092a012"
    end
    if Hardware::CPU.intel?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.5.0/bitfort-x86_64-unknown-linux-musl.tar.xz"
      sha256 "53f963f783704d92d3424edafecab1c9c7810693c383708c68279b5dcc692546"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "bitfort"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "bitfort"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "bitfort"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "bitfort"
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
