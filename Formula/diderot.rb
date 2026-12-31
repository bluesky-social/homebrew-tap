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
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.4/diderot_1.2.4_darwin_arm64.tar.gz"
      sha256 "74217d3d3a525d2ae06fdd742d5420130189c310f86fd271b733889238a11d52"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.4/diderot_1.2.4_darwin_amd64.tar.gz"
      sha256 "38c1065c36706b9f471beae03d8f1cac35121ad49e11261ccd4b5111994d0439"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.4/diderot_1.2.4_linux_arm64.tar.gz"
      sha256 "ca9a90428eedfa64aa91ad52c0c80aea28a6e98b38de89fe316d35d9727f0b2d"
    end
    on_intel do
      url "https://github.com/bluesky-social/diderot/releases/download/v1.2.4/diderot_1.2.4_linux_amd64.tar.gz"
      sha256 "aa2850b92cf2b12c8aa826de890132115d7e625b4415b7ad7a3e40f3b7fda3d0"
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
