# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.21.0.tgz"
      sha256 "0799d5308117d050032d857698bebde1ab5dad8ce264304b3fdf88b94f047e6d"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.21.0.tgz"
      sha256 "45f7c026a03776e9ce865951820f6de876a64318846e7c2b5c24660c463768f4"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.21.0.tgz"
      sha256 "2b1f001abfd9bc1d0ddacb437037c8610857e4706f759fe564745eeb4e131fb1"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.21.0.tgz"
      sha256 "f4f82a6da350e2fde8703029ee2216a9ec754076cf4411a4c56e33675bc9fdef"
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
