# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.20.5.tgz"
      sha256 "b634b190a2594e101a2b0c776515b04e844cc69cbb579c1154690896175088be"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.20.5.tgz"
      sha256 "1d5c3eb1729a282dfcaff3e612d479a24b797ded46c5d83e394c2e02b64d8979"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.20.5.tgz"
      sha256 "155339d056ab5a88136dbe5bad5a793c76de39df4178f19aacf4bd5c3b62c611"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.20.5.tgz"
      sha256 "61e82b75caac4b38e7cc9989feb2c85da3f6731358cf7a269385d2eddd993659"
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
