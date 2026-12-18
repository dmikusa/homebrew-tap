class GithubNotifications < Formula
  desc "A local web app for managing GitHub notifications"
  homepage "https://github.com/dmikusa/github-notifications"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dmikusa/github-notifications/releases/download/v0.1.1/github-notifications-aarch64-apple-darwin.tar.xz"
      sha256 "7867881060a7f74850501f6e6514d67641efa4ac04060dd8d77fbc389cb6f76e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmikusa/github-notifications/releases/download/v0.1.1/github-notifications-x86_64-apple-darwin.tar.xz"
      sha256 "31cdb291f20268a3991fc282983571d75e58a2e326d4e87b9793825ace2b3055"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dmikusa/github-notifications/releases/download/v0.1.1/github-notifications-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "af16f9399f13c2a9c56d9a8a62abeacaa5fe509d0842522c5a804359864dfd2a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmikusa/github-notifications/releases/download/v0.1.1/github-notifications-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0cd2ab62b1dd4195910dd20c12a457912f89a9781c38f0cc878e690f44fb647d"
    end
  end
  license "GPL-2.0-or-later"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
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
      bin.install "github-notifications"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "github-notifications"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "github-notifications"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "github-notifications"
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
