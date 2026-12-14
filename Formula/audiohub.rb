class Audiohub < Formula
  desc "Menu bar audio router: virtual devices, per-app routing and per-output EQ"
  homepage "https://github.com/bullockrm/audiohub"
  url "https://codeload.github.com/bullockrm/audiohub/tar.gz/refs/tags/v1.0.1"
  version "1.0.1"
  sha256 "a6b7ddcbc6f24d1ba8a3a98fb0721450e90fd6518809ceb263fc697718e9294d"
  license "MIT"
  head "https://github.com/bullockrm/audiohub.git", branch: "main"

  depends_on macos: :sonoma

  def install
    # Built with the Command Line Tools; signed ad hoc on this Mac, so Gatekeeper never quarantines it.
    system "make", "app", "SIGN=-", "VERSION=#{version}", "SWIFTFLAGS=--disable-sandbox"
    prefix.install "build/AudioHub.app"

    # Homebrew may not write to /Applications or /Library; audiohub-setup does those steps afterwards.
    libexec.install "scripts/install_driver.sh", "scripts/uninstall_driver.sh"
    inreplace "scripts/homebrew/audiohub-setup", "@OPT_PREFIX@", opt_prefix
    bin.install "scripts/homebrew/audiohub-setup"
  end

  def caveats
    <<~EOS
      To finish installing, run:
        audiohub-setup

      It puts AudioHub in Applications, installs the audio driver (asks for your password and
      restarts the macOS audio service) and opens AudioHub in the menu bar.
      Run it again after each `brew upgrade audiohub`.

      To remove AudioHub: audiohub-setup --uninstall && brew uninstall audiohub
    EOS
  end

  test do
    app = prefix/"AudioHub.app"
    assert_path_exists app/"Contents/Resources/AudioHubLoopback.driver"
    system "codesign", "--verify", "--deep", "--strict", app
    assert_match "audiohub-setup", shell_output("#{bin}/audiohub-setup --help")
    refute_match "@OPT_PREFIX@", (bin/"audiohub-setup").read
  end
end
