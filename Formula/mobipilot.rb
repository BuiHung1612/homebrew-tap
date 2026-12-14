class Mobipilot < Formula
  desc "Drive iOS Simulators and Android devices through the accessibility tree"
  homepage "https://github.com/BuiHung1612/mobipilot"
  url "https://github.com/BuiHung1612/mobipilot/releases/download/v0.1.0-alpha.9/mobipilot-aarch64-apple-darwin.tar.gz"
  version "0.1.0-alpha.9"
  sha256 "999b718605eaa82f7890be53ee930a8e4a50af4a1d8976f3d55b5033169eba8c"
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
