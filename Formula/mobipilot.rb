class Mobipilot < Formula
  desc "Drive iOS Simulators and Android devices through the accessibility tree"
  homepage "https://github.com/BuiHung1612/mobile-agent"
  url "https://github.com/BuiHung1612/mobile-agent/releases/download/v0.1.0-alpha.3/mobipilot-aarch64-apple-darwin.tar.gz"
  version "0.1.0-alpha.3"
  sha256 "6787e679e7bcb5ffd37a13273f30e3dd5e9bfe6c7e20e6f8d787c0bfded22295"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "mobipilot", "mobipilot-daemon", "mobipilot-mcp"
    prefix.install "THIRD-PARTY-NOTICES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mobipilot --version")
  end
end
