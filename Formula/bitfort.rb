class Bitfort < Formula
  desc "Encrypted project secrets, injected at run time"
  homepage "https://bitfort.dev"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.3.1/bitfort-aarch64-apple-darwin.tar.xz"
      sha256 "dfcaa8a7dc9d0d4f56661189746778e691deb5d3c1dc7b43449b9b04e58ac97c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.3.1/bitfort-x86_64-apple-darwin.tar.xz"
      sha256 "6f68de4ac2d91b5f88b2488b0d3867a1a7c321aa4fdcc7e2a6ebaf5235acc209"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.3.1/bitfort-aarch64-unknown-linux-musl.tar.xz"
      sha256 "94783a172b20efa81564ec42223a88220bde4ad6acb018c64bcbae876bddfdaa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.3.1/bitfort-x86_64-unknown-linux-musl.tar.xz"
      sha256 "a2a716b3d830fd2f9ed2d7a81ff88fe6860380f0cce9771df7be81d905016e63"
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
