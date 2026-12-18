class BindingTool < Formula
  desc "Generate Kubernetes service bindings for use with Cloud Native Buildpacks"
  homepage "https://github.com/dmikusa/binding-tool"
  version "1.24.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dmikusa/binding-tool/releases/download/v1.24.0/binding_tool-aarch64-apple-darwin.tar.xz"
      sha256 "20fd2a58fde171c3d20777082290747c6763b2619806ca0ed50a667f04131885"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmikusa/binding-tool/releases/download/v1.24.0/binding_tool-x86_64-apple-darwin.tar.xz"
      sha256 "a0aeea95a5690295ff4d88449e794892089eed3436818ec296b6e983a635096c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dmikusa/binding-tool/releases/download/v1.24.0/binding_tool-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8f479abeb82a1ac1a05105898e4e4b273c43b0277582f5b8a9c3de93b7a37dcd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmikusa/binding-tool/releases/download/v1.24.0/binding_tool-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e72edd19af9d4def94ac44136786616d09757fe12169bdc8b99de01387c85038"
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
      bin.install "bt"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "bt"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "bt"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "bt"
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
