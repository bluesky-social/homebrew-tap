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
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.3/diderot_1.2.3_darwin_arm64.tar.gz"
      sha256 "329a7209dbabbe1ade059ec8019de78a6f19715649f87ec0a20525bd26cb2860"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.3/diderot_1.2.3_darwin_amd64.tar.gz"
      sha256 "430337990dd341f1ba0ff7633fdd3ea445412f2981cbe533fe0ec41934fdc4c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.3/diderot_1.2.3_linux_arm64.tar.gz"
      sha256 "eb82d069cff3da09779391d6b39bc18f6bbd8f6f3a0aeb25e6467005d170284b"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.3/diderot_1.2.3_linux_amd64.tar.gz"
      sha256 "b6ceb94d2fbfc9fe8e4e6ae26ab8cfde161bbda1478f7136634b7a7ee1042c57"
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
