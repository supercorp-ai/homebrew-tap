# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.28.0.tgz"
      sha256 "db43f924b73f31f792e646301ee0982579940839f1d0172d69601fe3ffda082c"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.28.0.tgz"
      sha256 "1f0c98ff7671d67d7a487291a39667457d29f9734f7dfc6ed2146686af86563a"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.28.0.tgz"
      sha256 "ca2e0516ceed863c450527d6826f435fad432c989d620ae729d233e6cd7e0669"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.28.0.tgz"
      sha256 "e453161508820cccb8c5101861b1f7fce9f5c8a1387cff73dffc7f3d2ce09a8a"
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
