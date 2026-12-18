class Mobipilot < Formula
  desc "Drive iOS Simulators and Android devices through the accessibility tree"
  homepage "https://github.com/BuiHung1612/mobipilot"
  url "https://github.com/BuiHung1612/mobipilot/releases/download/v0.1.0-alpha.11/mobipilot-aarch64-apple-darwin.tar.gz"
  version "0.1.0-alpha.11"
  sha256 "6a16e8dd6e19690d3985e2bfc8d4226ba7b51a4745979e1ecdafc846f8c3c8cc"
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
