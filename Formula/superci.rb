# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.23.5.tgz"
      sha256 "56b070d962fbf1d35c54219f2741e3424f69202560a5479d9a89f4c4546f9e25"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.23.5.tgz"
      sha256 "368006019f8c5f920c9f86877303d94cc595c3e7bf4cf58d450d6da80926e335"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.23.5.tgz"
      sha256 "a72f74bc0d72cd0ee706492e4bc1b0bc5990b53add31cdc9a6b6423f1a9836c4"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.23.5.tgz"
      sha256 "ea606ae5eb27bb3a868097c2b412f28f881bd4ac41369c3df68753ba12c21e07"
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
