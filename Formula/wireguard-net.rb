class WireguardNet < Formula
  desc "Dynamic dual-stack WireGuard tunnel & macOS auto-healing daemon"
  homepage "https://github.com/adaex/wireguard-net"
  url "https://github.com/adaex/wireguard-net/releases/download/v6.12.3/wireguard-net_v6.12.3_darwin_arm64.tar.gz"
  version "6.12.3"
  sha256 "2762ac8787c4018a7e406d396e9898dba948a258b3efa7aeacd9da4a300dbc5b"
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
