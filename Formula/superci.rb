# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.23.9.tgz"
      sha256 "2578cdb6ca7956a2627f345ef17293204e21ee5e5086cb951ae1299608d5787e"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.23.9.tgz"
      sha256 "6727bb911b8dbb2706d5f851041effcf40348b94a954a88a496bec3cedd84f29"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.23.9.tgz"
      sha256 "8e71560b893561ab5cb886c0ee18e5168c071501fd1510f77cc6435a22e058c4"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.23.9.tgz"
      sha256 "8529e06bbc289fb226dd603f4793ac9eccc9d8b18c7af16237ae97d4e8c482e2"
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
