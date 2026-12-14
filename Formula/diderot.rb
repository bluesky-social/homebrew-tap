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
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.2/diderot_1.2.2_darwin_arm64.tar.gz"
      sha256 "e5774fe5ce42963bce23ee3b64551cc929274f3ebee0f66730073f7581c5c9c0"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.2/diderot_1.2.2_darwin_amd64.tar.gz"
      sha256 "feabaa6bb50f9457ba39f603b388d466fe6eafa495c1132b92fee56dd7641372"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.2/diderot_1.2.2_linux_arm64.tar.gz"
      sha256 "41a9554ecb61249579def7635645ef9d28b60718ba2d2d1bf5e27f2aac824947"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.2/diderot_1.2.2_linux_amd64.tar.gz"
      sha256 "650d50e55dac2a10f5555e49c224d6caa19fa5c49d1c609132dc320109a965cb"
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
