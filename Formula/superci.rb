# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.23.8.tgz"
      sha256 "eedb811890e66b8b773710c7a4270ab57594ede581e99dd80fde87eac55a392a"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.23.8.tgz"
      sha256 "074c4a4e9bebe4a4149837bb318697b10ab8c535df44e030b7bc281b73ecbcb2"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.23.8.tgz"
      sha256 "3f35c9fa639842fb6a3a32b485ef6a27a02f1fe2619d2cffbc325454c3c1d483"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.23.8.tgz"
      sha256 "641cf42df758371f1f6d2eff61d15e4314a99d53a206e1b12ab43ced05030a60"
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
