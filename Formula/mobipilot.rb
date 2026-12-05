class Mobipilot < Formula
  desc "Drive iOS Simulators and Android devices through the accessibility tree"
  homepage "https://github.com/BuiHung1612/mobile-agent"
  url "https://github.com/BuiHung1612/mobile-agent/releases/download/v0.1.0-alpha.2/mobipilot-aarch64-apple-darwin.tar.gz"
  version "0.1.0-alpha.2"
  sha256 "7906213b7f02418be4acc0a29e44cc3e631739056fb79cf5120d52287c842ea7"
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
