# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.25.0.tgz"
      sha256 "1a8c67a2e507bcdbbccc525a63326e21b7a7fa223072420ca60370cc0bb58d03"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.25.0.tgz"
      sha256 "6f6597103f1ec34e77c6a8ff9d81423d7c97403eda791b12bf36a6bbd206e09a"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.25.0.tgz"
      sha256 "6d8284756327b08d88bc741d11354d4fd8906e8fdaabcbc967b05ee5ee075529"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.25.0.tgz"
      sha256 "754e43f9349b01ef93d92b467c3a44df570c5c35a73273b9ca19133c0563802f"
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
