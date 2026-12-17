class Saturn < Formula
  desc "Run the Saturn agent visualizer as a local libkrun microVM"
  homepage "https://github.com/Zer0dot/saturn-selfhost"
  url "https://github.com/Zer0dot/saturn-selfhost/releases/download/selfhost-v0.3.7/saturn-aarch64-apple.tar.gz"
  version "0.3.7"
  sha256 "d8bc61f1f38b613ee57cb4670ce6faeab7d10079d6da8d85bc68a1d4305e816b"
  license "GPL-2.0-only"

  depends_on :macos
  depends_on arch: :arm64

  def install
    # The tarball root (after Homebrew strips the top dir) is bin/ lib/ libexec/
    # sbin/ share/, so the binary lands at libexec/bin/saturn.
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/saturn"
  end

  test do
    system bin/"saturn", "--version"
    system "/usr/bin/codesign", "--verify", "--strict", libexec/"libexec/Saturn.app"
  end
end
