class WireguardNet < Formula
  desc "Dynamic dual-stack WireGuard tunnel & macOS auto-healing daemon"
  homepage "https://github.com/adaex/wireguard-net"
  url "https://github.com/adaex/wireguard-net/releases/download/v6.12.5/wireguard-net_v6.12.5_darwin_arm64.tar.gz"
  version "6.12.5"
  sha256 "c5c0d8b66c06562a72c8d1e1dad7386f6efa1837d0cc0a3bf376dfb75eef86d1"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "wireguard-tools"

  def install
    bin.install "wireguard-net"
    bin.install_symlink "wireguard-net" => "wgn"
  end

  def caveats
    <<~EOS
      Homebrew 仅安装无特权 CLI（wireguard-net / wgn）。
      首次部署或升级系统级守护与 sudoers 时，请执行：
        core 节点：sudo wgn install core [选项]
        edge 节点：sudo wgn install edge [选项]
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wireguard-net version")
    assert_match version.to_s, shell_output("#{bin}/wgn version")
  end
end
