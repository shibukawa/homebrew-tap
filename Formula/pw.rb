# Rendered by .github/homebrew/render-formula.sh into shibukawa/homebrew-tap.
# Edit this template, not the copy in the tap.
class Pw < Formula
  desc "CLI for the Popcorn Web web application framework"
  homepage "https://github.com/shibukawa/popcornweb"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/shibukawa/popcornweb/releases/download/v0.6.0/pw_0.6.0_darwin_arm64.tar.gz"
      sha256 "96005d8560ba9a85a5dd6c713aa8956152106f0ce12a281af94e29fd829786e8"
    end
    on_intel do
      url "https://github.com/shibukawa/popcornweb/releases/download/v0.6.0/pw_0.6.0_darwin_amd64.tar.gz"
      sha256 "0d7de89ca219349cdf548a87d4c0e94c102eeeabef63dcd826470215b061d7c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shibukawa/popcornweb/releases/download/v0.6.0/pw_0.6.0_linux_arm64.tar.gz"
      sha256 "221d812135ae81ae7ae08ca5071113a3cdb66472de284fa8dd0988e19e4cddbe"
    end
    on_intel do
      url "https://github.com/shibukawa/popcornweb/releases/download/v0.6.0/pw_0.6.0_linux_amd64.tar.gz"
      sha256 "a5a26e1d01708bab3e5c82fc2f2edeaf31272df7b9958a011d487cb2757fbdae"
    end
  end

  livecheck do
    url "https://github.com/shibukawa/popcornweb.git"
    strategy :git
    regex(/^v(\d+(?:\.\d+)+)$/i)
  end

  def install
    bin.install "pw"
  end

  test do
    assert_match "pw #{version} ", shell_output("#{bin}/pw version")
    assert_match "Commands:", shell_output("#{bin}/pw help")
  end
end
