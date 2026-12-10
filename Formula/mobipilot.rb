class Mobipilot < Formula
  desc "Drive iOS Simulators and Android devices through the accessibility tree"
  homepage "https://github.com/BuiHung1612/mobile-agent"
  url "https://github.com/BuiHung1612/mobile-agent/releases/download/v0.1.0-alpha.6/mobipilot-aarch64-apple-darwin.tar.gz"
  version "0.1.0-alpha.6"
  sha256 "e79a5c82d0a906367119b9e996e7fb9889b7ba5807b730c7646dbaeb9a8f1bbe"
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
