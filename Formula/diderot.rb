# Written by bluesky-social/diderot's release workflow (scripts/homebrew-formula.sh). Do not edit.
class Diderot < Formula
  desc "Ask a Diderot server, and set up coding agents to use it"
  homepage "https://github.com/bluesky-social/diderot"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    skip "Each release publishes this formula"
  end

  on_macos do
    on_arm do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.5.0/diderot_1.5.0_darwin_arm64.tar.gz"
      sha256 "822ccfd141ee1d83bf38440244d222b4b9517a621b7b8f797c518584fb2d8624"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.5.0/diderot_1.5.0_darwin_amd64.tar.gz"
      sha256 "6560a68d5614b3c107d51a78944424ed2e9e3e6d282bf49712c5b9ca8c3fdeb5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.5.0/diderot_1.5.0_linux_arm64.tar.gz"
      sha256 "ef0d137f981623ff6273b20ac82df65a0aac17a36939f10a1a8d6c8a2a15cf44"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.5.0/diderot_1.5.0_linux_amd64.tar.gz"
      sha256 "7025612a63514902690ed303f29ee8d6050e48d12f48b53c00de4572ebf6e233"
    end
  end

  def install
    bin.install "diderot"
    # Homebrew installs README.md and the LICENSE-* files itself.
    doc.install "third-party"
  end

  def caveats
    <<~EOS
      To sign in to your Diderot server and set up your coding agents:
        diderot setup <server URL>
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diderot --version")
  end
end
