# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.25.2.tgz"
      sha256 "d7bd20fa1bbec76be389616a584497913de8ae44dc503498b613decd1362e5bb"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.25.2.tgz"
      sha256 "403d83041b6421d988c29977b04ee37efa722bb5576e918e54481c46785c392e"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.25.2.tgz"
      sha256 "7abbdb36e39a0bc1ca474fbf5e52751e9afabd7ffed043eaa0696bb945b41826"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.25.2.tgz"
      sha256 "8076ed7d0cfb4ef8a4015d69b09d5ea651a09fd172a0234343ef2a9c72266fc1"
    end
  end

  def install
    # npm's archive holds the program under package/, which Homebrew takes away when it unpacks.
    bin.install "superci"
  end

  test do
    assert_equal "superci #{version}", shell_output("#{bin}/superci --version").strip
  end
end
