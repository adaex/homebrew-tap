class MihomoCli < Formula
  desc "Minimalist macOS CLI & LaunchAgent manager for mihomo"
  homepage "https://github.com/adaex/mihomo-cli"
  version "26.12.122"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64
  depends_on "mihomo"

  url "https://github.com/adaex/mihomo-cli/releases/download/v26.12.122/mihomo-cli_v26.12.122_darwin_arm64.tar.gz"
  sha256 "e9a99b5a71bf99b797085936cfd8749f6d8a65c528dd4ae5168e029bf743c2cd"

  def install
    bin.install "mihomo-cli"
    bin.install_symlink "mihomo-cli" => "mh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mihomo-cli version")
  end
end
