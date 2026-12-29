# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.31.0.tgz"
      sha256 "623f76d7aaef6b2fa401360c288d04d513e397ee7362c91e02e19d63e113b39a"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.31.0.tgz"
      sha256 "bdad0389ac3e032cd1e5d7fc9896f66d29afed31a59e44ded4b2476a6f9450bd"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.31.0.tgz"
      sha256 "54af0c2412de86a0fa3f946c2b5536e026bb980da187f51f311660c1139e63bb"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.31.0.tgz"
      sha256 "4dd44a8ffaee7fbfed9f120a8fff673d68311a621310f21243dc5f7f304395a2"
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
