class WireguardNet < Formula
  desc "Dynamic dual-stack WireGuard tunnel & macOS auto-healing daemon"
  homepage "https://github.com/adaex/wireguard-net"
  url "https://github.com/adaex/wireguard-net/releases/download/v6.12.4/wireguard-net_v6.12.4_darwin_arm64.tar.gz"
  version "6.12.4"
  sha256 "eb5814d59efe5e6a3e06403289a90f6d04ae5299ad5b20cc33b7d2d9ffb2abc0"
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
