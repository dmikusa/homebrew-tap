class MemoryCalcWeb < Formula
  desc "Local web UI for exploring the Paketo JVM memory calculator"
  homepage "https://github.com/dmikusa/memory-calc-web"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dmikusa/memory-calc-web/releases/download/v#{version}/memory-calc-web_#{version}_darwin_arm64.tar.gz"
      sha256 "0abf4eb5eddb946f7e4d8532a43af687133b0bb6a73645555d8305e0b5617ba1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmikusa/memory-calc-web/releases/download/v#{version}/memory-calc-web_#{version}_darwin_amd64.tar.gz"
      sha256 "658a5bf95ea8bddc974b9ed8c564ba91981caee103597ab581238670d6c229ad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dmikusa/memory-calc-web/releases/download/v#{version}/memory-calc-web_#{version}_linux_arm64.tar.gz"
      sha256 "f6c140fba3e28644c51827ac298db886e6c465149e8d8ddad2269e8ba20d6539"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmikusa/memory-calc-web/releases/download/v#{version}/memory-calc-web_#{version}_linux_amd64.tar.gz"
      sha256 "9e3ad82a1f8d52f28f60e71fe9784337f3ee4aa8680e0c63ed9c0523f58de4e0"
    end
  end

  def install
    bin.install "memory-calc-web"
  end

  test do
    assert_match "Usage of", shell_output("#{bin}/memory-calc-web -h 2>&1")
  end
end
