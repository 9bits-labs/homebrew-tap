class Bitfort < Formula
  desc "Encrypted project secrets, injected at run time"
  homepage "https://bitfort.dev"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.2.1/bitfort-aarch64-apple-darwin.tar.xz"
      sha256 "3bf8bbd530e2e5e322a9d3da5e2f37a4445f707e8cab2745a777b1720810b928"
    end
    if Hardware::CPU.intel?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.2.1/bitfort-x86_64-apple-darwin.tar.xz"
      sha256 "de1a5b6802a21f512561e6b51c14fe8140f5cb28525d32af38909122404cf368"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.2.1/bitfort-aarch64-unknown-linux-musl.tar.xz"
      sha256 "dee52fe022ee61444113ce4975d83eaeaf8423ce58ab3598ed1311c3a2f0abf5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.2.1/bitfort-x86_64-unknown-linux-musl.tar.xz"
      sha256 "20f73e1a3b809a1f60d0309bb5670fda554d10e52b2321214a1aa190b43fb454"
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
