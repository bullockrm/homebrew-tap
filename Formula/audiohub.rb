class Audiohub < Formula
  desc "Menu bar audio router: virtual devices, per-app routing and per-output EQ"
  homepage "https://github.com/bullockrm/audiohub"
  url "https://codeload.github.com/bullockrm/audiohub/tar.gz/refs/tags/v1.0.0"
  version "1.0.0"
  sha256 "f1d4457c064c7c1c3437bcb84b7d566d01c2c36b3e1755b9b2977f271603d609"
  license "MIT"
  head "https://github.com/bullockrm/audiohub.git", branch: "main"

  depends_on macos: :sonoma

  def install
    # Built with the Command Line Tools; signed ad hoc on this Mac, so Gatekeeper never quarantines it.
    system "make", "app", "SIGN=-", "VERSION=#{version}", "SWIFTFLAGS=--disable-sandbox"
    prefix.install "build/AudioHub.app"
  end

  def caveats
    <<~EOS
      To finish installing AudioHub:
        1. Put it in Applications:
             ln -sfn #{opt_prefix}/AudioHub.app /Applications/AudioHub.app
        2. Open AudioHub (menu bar), go to Setup and click "Install driver…".
           It asks for your password and restarts the macOS audio service.
        3. Allow Microphone and System Audio Recording when macOS asks.

      AudioHub is signed ad hoc, so macOS asks for those permissions again after each upgrade.
      After `brew upgrade audiohub`, reinstall the driver from Setup if AudioHub says it changed.
    EOS
  end

  test do
    app = prefix/"AudioHub.app"
    assert_path_exists app/"Contents/Resources/AudioHubLoopback.driver"
    system "codesign", "--verify", "--deep", "--strict", app
  end
end
