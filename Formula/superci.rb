# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.23.3.tgz"
      sha256 "7c57b8ab1002106239367fd9143ad9d204d8727f91c02c19d4a5ca45f5f5a9ea"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.23.3.tgz"
      sha256 "e96dcf5d38f105805a62241de352609c9c3fa806e602802500205ef85a8672a7"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.23.3.tgz"
      sha256 "b4e609c2710250d664b570da70312446acbef046e2c35cd45897c7a1d928f277"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.23.3.tgz"
      sha256 "463972254e5188c7f86363a7716eeea8abd40be5f3ed13ab469c00f06a7bf52f"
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
