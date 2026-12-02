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
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.1/diderot_1.2.1_darwin_arm64.tar.gz"
      sha256 "14fd5264b67e688ac6a2c2f49920806deadd2c307b36db035ab676a9d719529d"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.1/diderot_1.2.1_darwin_amd64.tar.gz"
      sha256 "907f82294dc50ff059633b53f284805faba1d27e6b5622761f72eb22f7574cfe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.1/diderot_1.2.1_linux_arm64.tar.gz"
      sha256 "75c5da2874ce9131a8a1c067c8dc96b283f480f8ec7dd795d5428f6ed61e0822"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.1/diderot_1.2.1_linux_amd64.tar.gz"
      sha256 "e5fa3289bcf4f4797c09eecf153a5184f591febc42fbf6c2a8897f9b99f79593"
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
