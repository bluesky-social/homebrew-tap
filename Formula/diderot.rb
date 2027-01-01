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
      url "https://github.com/bluesky-social/diderot/releases/download/v1.6.0/diderot_1.6.0_darwin_arm64.tar.gz"
      sha256 "4c91eb9377cfc05d45287732d2a5d250a48293637758b947d452819e0e2c249f"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.6.0/diderot_1.6.0_darwin_amd64.tar.gz"
      sha256 "f8d7f4fe14b87f3955a1eba84dad0be1868adfb655390be2477d03d7dd443ac3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.6.0/diderot_1.6.0_linux_arm64.tar.gz"
      sha256 "86cb82809f4bd86430877a0c60fd3a26ab9b33c5a12df08f743f845f3d4d9a9e"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.6.0/diderot_1.6.0_linux_amd64.tar.gz"
      sha256 "22f3217b599fa96dec7febbfcbb17260205bc7b0470a33fb9352c991fec6644c"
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
