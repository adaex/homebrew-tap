class CronUp < Formula
  desc "Warm up interactive Claude Code sessions for scheduled tasks"
  homepage "https://github.com/adaex/cron-up"
  url "https://github.com/adaex/cron-up/releases/download/v6.12.1/cron-up_v6.12.1_darwin_arm64.tar.gz"
  version "6.12.1"
  sha256 "c2966bbfe37612176e18394170e8a9dac87c71a7d637205e64c5c124dd519ec3"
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
