# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.25.1.tgz"
      sha256 "ceb6b59250854610782ef1daa796458ef7ba4fa6e03fa0b5ce248dadb5949d89"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.25.1.tgz"
      sha256 "2b1fe886270ee56a6a69bd499908e89927542cc84954444c2865ac708a065776"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.25.1.tgz"
      sha256 "77125397f823c5d3b54532f2faab523118c139f6569ff02a3318736c078532b7"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.25.1.tgz"
      sha256 "ff03c61ccd31b9994299304b65d09e7602106282e5e922a8ac09c6b5f40ee857"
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
