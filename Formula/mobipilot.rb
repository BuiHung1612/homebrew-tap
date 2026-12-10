class Mobipilot < Formula
  desc "Drive iOS Simulators and Android devices through the accessibility tree"
  homepage "https://github.com/BuiHung1612/mobipilot"
  url "https://github.com/BuiHung1612/mobipilot/releases/download/v0.1.0-alpha.7/mobipilot-aarch64-apple-darwin.tar.gz"
  version "0.1.0-alpha.7"
  sha256 "9488143a3a3933adc6e0178616306ddd4038697552db34bbb04e4d0b1ce47bea"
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
