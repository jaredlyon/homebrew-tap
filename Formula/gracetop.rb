class Gracetop < Formula
  desc "Read-only terminal monitor for NVIDIA GB10 / DGX Spark unified memory"
  homepage "https://github.com/jaredlyon/gracetop"
  version "0.2.0"
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jaredlyon/gracetop/releases/download/v0.2.0/gracetop-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "156fd85dbe7fb488b901764e832ed77744553a08f91138914dc76dfb989040a9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jaredlyon/gracetop/releases/download/v0.2.0/gracetop-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cb51da8a38e56ea615de89a3c6ad041c46cd90ee473e90dfef7880a77d3ff862"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-unknown-linux-gnu": {},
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
    if OS.linux? && Hardware::CPU.arm?
      bin.install "gracetop"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "gracetop"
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
