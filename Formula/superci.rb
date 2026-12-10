# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.23.1.tgz"
      sha256 "e72af01ff4f4ae38c7ad7d335e373b07cd3b28c9520bf8bd330f118c4bbb0182"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.23.1.tgz"
      sha256 "b2d5c612c8e444211999b3924f02c62b35c575abac3cbd6b9090733370b75f52"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.23.1.tgz"
      sha256 "33722d437d57d3b26a2b11225d14a9ba080925230a728a94676d12e0d17ce66c"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.23.1.tgz"
      sha256 "5853874d9e8da67112c046494b8413745da89ba67ce0b3f41b6241116f73a942"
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
