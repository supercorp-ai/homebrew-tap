# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.22.0.tgz"
      sha256 "bb2b00e115a19d798e42fa5bb9992fea9b73454dee4d545cfd385b80927c2453"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.22.0.tgz"
      sha256 "e152e8e5535169a6d04f7bc01f21db92e05edee7d65b6ab9062e3fca7d2b782b"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.22.0.tgz"
      sha256 "3f08133f405277b798980987ed8c6df025d2aafbf9f8dc8b891218fa0e0cb3ca"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.22.0.tgz"
      sha256 "cd5d463261b3a9d9714eb2dfcd7eb11a553ab7968333162ab23b2a0c02db1e51"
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
