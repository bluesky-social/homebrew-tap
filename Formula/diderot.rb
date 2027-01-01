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
      url "https://github.com/bluesky-social/diderot/releases/download/v1.3.0/diderot_1.3.0_darwin_arm64.tar.gz"
      sha256 "12b55cda7a8eecd6ede2abb2da06ca77179aa735bfb61fc6b01f6b44e86a88b6"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.3.0/diderot_1.3.0_darwin_amd64.tar.gz"
      sha256 "f76fa50b501d21ec481c9f71e5d1b90c46ed0e417901447c2ac5f42a43e37a9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.3.0/diderot_1.3.0_linux_arm64.tar.gz"
      sha256 "b2fc3c303fd0ae6809918126f250c4ac301546fd114f40dc9e5ae2398d15d751"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.3.0/diderot_1.3.0_linux_amd64.tar.gz"
      sha256 "021965f7428d95cfc47d0b36be4bfc0b6ecbade34a4fe57a0f1ddef214c9e4e7"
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
