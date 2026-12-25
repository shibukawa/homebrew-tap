# Written by the release of bacon (packaging/homebrew/formula.sh in
# shibukawa/bacon): the next release replaces changes made here.
class BaconEngine < Formula
  desc "Docker-compatible container runtime without a Linux kernel"
  homepage "https://github.com/shibukawa/bacon"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/shibukawa/bacon/releases/download/v0.1.0/bacon-0.1.0-macos-arm64.tar.gz"
      sha256 "2017c7fdec553ffe9afd786751a5092ce1ffa652e810c299219b6d55f95e4f57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shibukawa/bacon/releases/download/v0.1.0/bacon-0.1.0-linux-arm64.tar.gz"
      sha256 "2dd2a9f1cd090b61de63acfd10241ab03ef0f762c30d12d1277953650aaec3a3"
    end
    on_intel do
      url "https://github.com/shibukawa/bacon/releases/download/v0.1.0/bacon-0.1.0-linux-x64.tar.gz"
      sha256 "72cf5e570a767f80eee826a03f2dfc135d84e6ff03cf7a369d1b91b8fd2a08ba"
    end
  end

  conflicts_with "bacon", because: "both install a `bacon` binary"

  def install
    # bacon finds what it runs (docker-cli, bacon-stub) from where it is
    # itself; only bacon goes on PATH.
    libexec.install "bin", "docker-cli"
    libexec.install "lib", "libexec", "licenses" if OS.mac? # for --gpus and sound
    bin.install_symlink libexec/"bin/bacon"
    prefix.install "bacon.app" if OS.mac?
  end

  def caveats
    s = <<~EOS
      The command is bacon. The name docker stays Docker's own; to give it to bacon:
        bacon install docker
      Before you uninstall bacon-engine, undo what bacon set up for you:
        bacon serve stop; bacon service uninstall; bacon uninstall docker
    EOS
    on_macos do
      s += <<~EOS
        The app for the menu bar is bacon.app. To have it in Applications:
          ln -sfn #{opt_prefix}/bacon.app /Applications/bacon.app
      EOS
    end
    on_linux do
      s += <<~EOS
        bacon is faster when your user can open /dev/kvm. On most systems:
          sudo usermod -aG kvm $USER   # then log in again
      EOS
    end
    s
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bacon version")
    assert_path_exists libexec/"docker-cli/bacon-docker"
  end
end
