class TinyHealthChecker < Formula
  desc "A tiny health checker for use in containers with Docker health checks"
  homepage "https://github.com/dmikusa/tiny-health-checker"
  version "0.40.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dmikusa/tiny-health-checker/releases/download/v0.40.0/tiny-health-checker-aarch64-apple-darwin.tar.xz"
      sha256 "c79907608578077177a6ebed70860da8855f28be6bd82de33c945ce351e3b758"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmikusa/tiny-health-checker/releases/download/v0.40.0/tiny-health-checker-x86_64-apple-darwin.tar.xz"
      sha256 "d8e567adbcd54588ff92b17997fcec2334ad3185e296ba95ee3418c4a456fb0c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dmikusa/tiny-health-checker/releases/download/v0.40.0/tiny-health-checker-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "75b8762adc72588feea2a44f49404843e632f8a474722ef0f7a88fa7416c727b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmikusa/tiny-health-checker/releases/download/v0.40.0/tiny-health-checker-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b257df61d5166b37315e500cbfb31cd97b297d4a5a5fc2a4c17065758959cc91"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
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
      bin.install "thc"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "thc"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "thc"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "thc"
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
