class MihomoCli < Formula
  desc "Minimalist macOS CLI & LaunchAgent manager for mihomo"
  homepage "https://github.com/adaex/mihomo-cli"
  version "26.12.123"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64
  depends_on "mihomo"

  url "https://github.com/adaex/mihomo-cli/releases/download/v26.12.123/mihomo-cli_v26.12.123_darwin_arm64.tar.gz"
  sha256 "7ca74c1ad742b9c02a120bd9f7db2ed09f27f03aeb6d8190cf82bac759856c42"

  def install
    bin.install "mihomo-cli"
    bin.install_symlink "mihomo-cli" => "mh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mihomo-cli version")
  end
end
