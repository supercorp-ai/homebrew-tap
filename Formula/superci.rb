# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.23.0.tgz"
      sha256 "d807bfed2ef2011085389e440d5b400aab0ac096e620fcb4b668be6c9d8fa733"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.23.0.tgz"
      sha256 "85f0c2bac712b0e82c99bda8ae806b9fb6a3df6e0241908ebb5f314083c5c7cb"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.23.0.tgz"
      sha256 "c004a1d5f504df20f58786689cc6ecd8fa895fb4a40f13fdf3f5b1d82b88cd2c"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.23.0.tgz"
      sha256 "6103ae51b0bc3765cb12e3e684f5be2fc0870a75aed68e561abbc9ef6fbb5467"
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
