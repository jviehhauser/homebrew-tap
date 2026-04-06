class Firewally < Formula
  desc "Local-first package firewall for npm, bun, pnpm, pixi, pip, and uv"
  homepage "https://github.com/jviehhauser/firewally"
  url "https://github.com/jviehhauser/firewally/releases/download/v0.0.1/firewally-0.0.1-macos-arm64.tar.gz"
  sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  license "MIT"
  version "0.0.1"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/firewally"

    # Install macOS app to Applications
    if Dir.exist?(libexec/"Firewally.app")
      prefix.install libexec/"Firewally.app"
    end
  end

  service do
    run [opt_bin/"firewally", "daemon", "start", "--foreground"]
    keep_alive true
    log_path var/"log/firewally.log"
    error_log_path var/"log/firewally.log"
    environment_variables FIREWALLY_DAEMON: "1"
  end

  def caveats
    <<~EOS
      To start the firewall daemon:
        brew services start firewally

      To install PATH shims (auto-intercept npm/bun/pip/pixi):
        firewally shim install
        echo 'export PATH="$HOME/.firewally/shims:$PATH"' >> ~/.zshrc

      To launch the menu bar app:
        open #{prefix}/Firewally.app
    EOS
  end

  test do
    assert_match "firewally", shell_output("#{bin}/firewally --version")
  end
end
