# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.33.0.tgz"
      sha256 "e3562d54355531d207053c33fd55a54e0bb4b97c23b533044e59921801e5c415"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.33.0.tgz"
      sha256 "5a28dfcde9441febb57349c668a17d1e4c469a4b079595d93fece6dc76a1ad60"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.33.0.tgz"
      sha256 "e9884490c866836b6bb2f2ec02578b73115d64261e6ded5dd633d9ba6ac38bec"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.33.0.tgz"
      sha256 "435630b4b317804ea3d08ee0fb7d6a00eaaf5e48da013fda58f7d33ce16a0523"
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
