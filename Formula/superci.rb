# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.27.0.tgz"
      sha256 "396a8aa43ac21b97376125ea8fc927b5a92c0907b6df829b3977d7e12f7ca9b1"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.27.0.tgz"
      sha256 "48309474ab62780abd8d7e9f51f71c112fd68a7b40b1f2a8bf98bc84d8287a62"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.27.0.tgz"
      sha256 "0b87f6a3b35db28689646be2cce27fef20b872046e954cef38578a07f9cc940f"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.27.0.tgz"
      sha256 "e4a40116e488d80206bdd6ac011cafeae077718e797430f5620ac5da5f70637b"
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
