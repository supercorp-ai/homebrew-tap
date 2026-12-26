# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.29.0.tgz"
      sha256 "8ea1c340d4de8fdaf6766a6a3671e7fbdd043eb8f5615062cdf6095ed1129c3f"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.29.0.tgz"
      sha256 "c55ac94f6812bd7fb55584852c6c4d245e39e89cb5c86b8a66ce5aa5927290a4"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.29.0.tgz"
      sha256 "8683584257ac987026e69635679c39716050a69ca7b24c0c56644d2accb9af85"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.29.0.tgz"
      sha256 "67c135c61bcbe578e8ce5fac9ac1fd0aeb0b914d02afe75a6b2cd66c4aaa0189"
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
