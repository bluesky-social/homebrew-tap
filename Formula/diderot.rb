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
      url "https://github.com/bluesky-social/diderot/releases/download/v1.4.0/diderot_1.4.0_darwin_arm64.tar.gz"
      sha256 "f4a0fa56a349b9ea46ac48cdb719606f1dbdfe2926a8386b7eb060e03a7c7bef"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.4.0/diderot_1.4.0_darwin_amd64.tar.gz"
      sha256 "47019b24602235a2e4befab3f021d208d7ba3a23cb8b566972e3c6a11a7f5849"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.4.0/diderot_1.4.0_linux_arm64.tar.gz"
      sha256 "1ff2a91f14f081dec539eaac3f3df8d88f2289685293b723768196da7e4126f1"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.4.0/diderot_1.4.0_linux_amd64.tar.gz"
      sha256 "c3ed480510a20715643ac2df59ef146ae0d32b107d05ddfe077506490299ca48"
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
