# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.25.3.tgz"
      sha256 "9b3e325fc5ea43ce1e19f2fa61feb40f31f45781c2352c2e9c542be2ad43f060"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.25.3.tgz"
      sha256 "f1321a85919dfce0ed558bc4c326e9313139e43f5233b9a1c3052190b3f81402"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.25.3.tgz"
      sha256 "9cef69fb0797dbdced2f026514f13ea693b709d266f158e5e9b4d0d05e984b5a"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.25.3.tgz"
      sha256 "bb4068f7fe174d47790c61984d703c1914915afe318c86c2b269206bfe389c64"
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
