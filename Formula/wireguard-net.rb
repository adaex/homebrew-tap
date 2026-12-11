class WireguardNet < Formula
  desc "Dynamic dual-stack WireGuard tunnel & macOS auto-healing daemon"
  homepage "https://github.com/adaex/wireguard-net"
  url "https://github.com/adaex/wireguard-net/releases/download/v6.12.2/wireguard-net_v6.12.2_darwin_arm64.tar.gz"
  version "6.12.2"
  sha256 "ea45d8569be070bab517fb330ca77bf7654125da4ad8139fb764792ef190cf61"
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
