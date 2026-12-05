# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.21.1.tgz"
      sha256 "ae852c7abdfdba7f3cfe9b4197e0aec40f83508626b9831f8b538ea03e7ee17e"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.21.1.tgz"
      sha256 "bb0f84daab5fdfeabdccc66bc3f8cbf211ad505e1f098ce575ca897f3c2b9f8f"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.21.1.tgz"
      sha256 "b475eebe8925e511093b0dcd0a958aa10b06dc09ee15801f24ac389b0ec80019"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.21.1.tgz"
      sha256 "2e59e54fa11aa50dbfe0ea7e390f0c10c6d94b202abb1c9e9209b7d27b3ed1d1"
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
