class MihomoCli < Formula
  desc "Minimalist macOS CLI & LaunchAgent manager for mihomo"
  homepage "https://github.com/adaex/mihomo-cli"
  url "https://github.com/adaex/mihomo-cli/releases/download/v26.12.124/mihomo-cli_v26.12.124_darwin_arm64.tar.gz"
  version "26.12.124"
  sha256 "3bc0d036db49f10718f6084a289c5b7e29db926918b651a445f2a5b4cbe5843e"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "mihomo"

  def install
    bin.install "mihomo-cli"
    bin.install_symlink "mihomo-cli" => "mh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mihomo-cli version")
    assert_match version.to_s, shell_output("#{bin}/mh version")
  end
end
