class Bintrim < Formula
  desc "A CLI utility for stripping legacy x86_64 architectures from macOS universal binaries"
  homepage "https://github.com/ecklf/bintrim"
  version "0.1.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/ecklf/bintrim/releases/download/v0.1.0/bintrim-macos-arm64"
  sha256 "1afa34a1a485263580bda79d85172681b1f7f6135de351f98f1258f0e698e0c2"

  def install
    bin.install "bintrim-macos-arm64" => "bintrim"
  end

  test do
    system "#{bin}/bintrim", "--version"
  end
end
