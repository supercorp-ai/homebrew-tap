# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.23.7.tgz"
      sha256 "a209b59cf60ae33b1e74c9ac31968cf61f0eebc768b8074753d2ab2c7b35f931"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.23.7.tgz"
      sha256 "85045e2cb32c022887457f03202c92df9b337965ff7ca2484043cfa9f1b30351"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.23.7.tgz"
      sha256 "2a77f1f63b9e44c6d6eacda2399438134e1d9f2059805fa1b853b6b2064f847a"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.23.7.tgz"
      sha256 "55f3461a09c47386e523c2e55dcc32d2adb5226fad61739fb2011f746cf8747b"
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
