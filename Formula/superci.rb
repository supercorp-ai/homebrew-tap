# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.23.6.tgz"
      sha256 "e0913d3e6f67b4c2eefbc1fe62682d524ee963930738b7b8a46c07f299140a50"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.23.6.tgz"
      sha256 "3829818e87d109b1ce89c2fdb36817c85771da4931681d1f1d5e661775231da0"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.23.6.tgz"
      sha256 "23f586d8ca74503947996d1c776756bb4372577438e7ad0e6ebc11c97d34dec2"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.23.6.tgz"
      sha256 "f0c1bfdfacd14b5ee4be93b3fe312e0912b4e2733b0e9d707ba5d3b014bc39cc"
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
