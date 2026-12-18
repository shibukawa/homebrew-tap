# Written by bonsaiai's release (packaging/homebrew/formula.sh in shibukawa/bonsaiai): changes here are replaced
# at the next release.
class Bonsaiai < Formula
  desc "Language, speech and image models on the NPU: chat, agents, transcription"
  homepage "https://github.com/shibukawa/bonsaiai"
  license "Apache-2.0"

  # what the release builds: macOS on Apple Silicon, Linux on x86-64
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/shibukawa/bonsaiai/releases/download/v0.5.2/bonsaiai_v0.5.2_darwin_arm64.tar.gz"
      sha256 "e428612a68173676ce55f28009e8eb4a3567e88870e85936b8c8c7c6e45abde7"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/shibukawa/bonsaiai/releases/download/v0.5.2/bonsaiai_v0.5.2_linux_amd64.tar.gz"
      sha256 "e30baf4fe1b3d5c179fb8a3f8a4df7d32b039bacc66ddfd0886d95dd61fb9746"
    end
  end

  def install
    # the commands together: they start the bonsaiaid beside them when they need it
    bin.install Dir["bonsaiai*"]
    prefix.install "licenses"
    doc.install "README.md", "README.ja.md"
  end

  def caveats
    <<~EOS
      The commands start bonsaiaid when they need it, and it exits when idle. To have the
      service manager start it (launchd, systemd):
        bonsaiai service install
      After an upgrade, the bonsaiaid running from before exits once its models are idle and
      the next command starts the new one; bonsaiai service stop ends it at once.
    EOS
  end

  test do
    assert_match "bonsaiaid", shell_output("#{bin}/bonsaiai service --help")
  end
end
