class WireguardNet < Formula
  desc "Dynamic dual-stack WireGuard tunnel & macOS auto-healing daemon"
  homepage "https://github.com/adaex/wireguard-net"
  url "https://github.com/adaex/wireguard-net/releases/download/v6.12.6/wireguard-net_v6.12.6_darwin_arm64.tar.gz"
  version "6.12.6"
  sha256 "49ce9d69c892286bc7c1f57c6efe5502f52281d6f9e877bca32fec27a28e701c"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "wireguard-tools"

  def install
    bin.install "wireguard-net"
    bin.install_symlink "wireguard-net" => "wgn"
    libexec.install "wireguard-go" if File.exist?("wireguard-go")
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
    assert_match "wireguard-go", shell_output("#{libexec}/wireguard-go --version") if (libexec/"wireguard-go").exist?
  end
end
