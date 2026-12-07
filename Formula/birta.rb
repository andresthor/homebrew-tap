class Birta < Formula
  desc "Preview markdown files in the browser with GitHub-style rendering"
  homepage "https://github.com/andresthor/birta"
  version "0.24.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/andresthor/birta/releases/download/v0.24.1/birta-aarch64-apple-darwin.tar.xz"
      sha256 "86e339742fdb354b41fe48cfab2b399e9e8ca8c9873cf56f44f4512f948557ce"
    end
    if Hardware::CPU.intel?
      url "https://github.com/andresthor/birta/releases/download/v0.24.1/birta-x86_64-apple-darwin.tar.xz"
      sha256 "f0044c3906682088a15684f6d9554a8e0c896746fd3d760ad0597641e92ec184"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/andresthor/birta/releases/download/v0.24.1/birta-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4e6c5f82e4972a9af0dac3ab0e23d4c4671c2214d4d30913c9ed245a2d2050db"
    end
    if Hardware::CPU.intel?
      url "https://github.com/andresthor/birta/releases/download/v0.24.1/birta-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cdf4acd237198daa8c885a19d2d31fb382649f5d0fee707bbe0dbcbec58a6efb"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "birta"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "birta"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "birta"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "birta"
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
