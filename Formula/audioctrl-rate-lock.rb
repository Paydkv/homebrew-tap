class AudioctrlRateLock < Formula
  desc "Keep a macOS audio device at a fixed sample rate"
  homepage "https://github.com/Paydkv/audioctrl-rate-lock"
  url "https://github.com/Paydkv/audioctrl-rate-lock/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "438d0f58f781f006e09aeaf86d8c783f0aad680d11838f3b2a4277a5abc22c1e"
  license "MIT"

  depends_on :macos

  def install
    system "swift", "build", "--configuration", "release", "--disable-sandbox"
    bin.install ".build/release/audioctrl-rate-lock"
  end

  def caveats
    <<~EOS
      A running background helper keeps using the version it was started from.
      After an upgrade, save a lock again or log out and back in:
        audioctrl-rate-lock lock <device> sample-rate <rate>

      Remove your locks before uninstalling, so that no helper is left behind:
        audioctrl-rate-lock unlock <device>
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/audioctrl-rate-lock --version").strip
  end
end
