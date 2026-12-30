# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.32.1.tgz"
      sha256 "d66747f7a3519951f4f7e8cbfb97e1b12f22ef588efb990d74f2cda924c22c3d"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.32.1.tgz"
      sha256 "71da4b4905dcc28f0217b3a6993d366e6627b766b7dbcadcd9cf115912060fbe"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.32.1.tgz"
      sha256 "d84e7be8cf5e344114e3d01d9f054e0cd4fdc999d956dd7b59167f90402fbf74"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.32.1.tgz"
      sha256 "e466d6b9cb242804da377874c55d2d9a6fc8b4bf4c124bd65cd4b5537c794521"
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
