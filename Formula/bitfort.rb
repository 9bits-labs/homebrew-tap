class Bitfort < Formula
  desc "Encrypted project secrets, injected at run time"
  homepage "https://bitfort.dev"
  version "0.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.6.1/bitfort-aarch64-apple-darwin.tar.xz"
      sha256 "2a4cb83dbac2e584ca5d9657f972565732a5216f6e7edd7319315d14186e63fa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.6.1/bitfort-x86_64-apple-darwin.tar.xz"
      sha256 "94dfcba4fe3b90dcfa880758b42a73a03ca352908962b318aedaa4f82ac62d24"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.6.1/bitfort-aarch64-unknown-linux-musl.tar.xz"
      sha256 "5789a16454854af9e091519baa633f7a79ff66dc1564e8426fe36e59cb7811cb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/9bits-labs/bitfort/releases/download/v0.6.1/bitfort-x86_64-unknown-linux-musl.tar.xz"
      sha256 "63a995ef806005ecd3ce136dea2424aaf8e1354abc41874287f604bbe96c9e08"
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
