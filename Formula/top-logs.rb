class TopLogs < Formula
  desc "Tops logs is a tool which can be used to parse through access logs to understand usage trends and hunt for problems"
  homepage "https://github.com/dmikusa/top-logs"
  version "1.90.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dmikusa/top-logs/releases/download/v1.90.0/top-logs-aarch64-apple-darwin.tar.xz"
      sha256 "15526ebaf2a5499dff646e930572a8e5411c20891b0ec12989139c34c42b3156"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmikusa/top-logs/releases/download/v1.90.0/top-logs-x86_64-apple-darwin.tar.xz"
      sha256 "c245df1c0fdb2a9c14263a8fe5ef8289ad121676343741ea5f33ef676cb2a76c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dmikusa/top-logs/releases/download/v1.90.0/top-logs-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1b07476836e1e60687d960166fc07838ff6abce610da84f8e64b9bdb392f544f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmikusa/top-logs/releases/download/v1.90.0/top-logs-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2a066218825f84757a04779b3191d287910f0b2d4b15b99920f2e4126947e8b5"
    end
  end
  license "Apache-2.0"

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
      bin.install "top-logs"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "top-logs"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "top-logs"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "top-logs"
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
