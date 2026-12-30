class Bitfort < Formula
  desc "Encrypted project secrets, injected at run time"
  homepage "https://bitfort.dev"
  version "0.6.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.6.2/bitfort-aarch64-apple-darwin.tar.xz"
      sha256 "1c51ef7ba24ac5d6bff3e99cff4d0b3694bf9c44c93191175f4ffe858a78a8f0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.6.2/bitfort-x86_64-apple-darwin.tar.xz"
      sha256 "1b2884963edc1f47af15966780963a7c7269edccc6a3e57c0cb55a3e8f030d49"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.6.2/bitfort-aarch64-unknown-linux-musl.tar.xz"
      sha256 "084ecdfd3c55fe0dfce58185d1a8510eebf97edd7208b9aa689c08bf4801f48b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.6.2/bitfort-x86_64-unknown-linux-musl.tar.xz"
      sha256 "fae6b05eda6f484a8e01380ce4a7c556f1ab99bf5ace57954520a14eb7024453"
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
