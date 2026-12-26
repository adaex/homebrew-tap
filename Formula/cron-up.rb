class CronUp < Formula
  desc "Warm up interactive Claude Code sessions for scheduled tasks"
  homepage "https://github.com/adaex/cron-up"
  url "https://github.com/adaex/cron-up/releases/download/v6.12.2/cron-up_v6.12.2_darwin_arm64.tar.gz"
  version "6.12.2"
  sha256 "09ef424d8dac83c7c1b28c36c67e71cd6f688ed81f88e67906bd62c3a5468f54"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "cron-up"
  end

  def caveats
    "After reviewing the scan roots, run cron-up install to enable the LaunchAgent."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cron-up version")
  end
end
