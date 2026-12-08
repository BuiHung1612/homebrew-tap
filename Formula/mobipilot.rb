class Mobipilot < Formula
  desc "Drive iOS Simulators and Android devices through the accessibility tree"
  homepage "https://github.com/BuiHung1612/mobile-agent"
  url "https://github.com/BuiHung1612/mobile-agent/releases/download/v0.1.0-alpha.4/mobipilot-aarch64-apple-darwin.tar.gz"
  version "0.1.0-alpha.4"
  sha256 "20438874d45dafdbaa3280d6b380537c6aa98a8ddecf681feaceacffe2992951"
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
