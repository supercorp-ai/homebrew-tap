# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.32.0.tgz"
      sha256 "46978a6640bea7d0d4428ceaef03e20ee669e5d19982ed265feabae39fca88a0"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.32.0.tgz"
      sha256 "d47a8471cdd1e900272bd45355bbebd50de05051fab4b539e03ab69e5cf598cf"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.32.0.tgz"
      sha256 "1a07620a1f5239094cb89967f8ea76595a8682ce4ea87d129743875d31b3c920"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.32.0.tgz"
      sha256 "e52ada3cd1ffe8728e2056df6f6d83629952938b5e6d3bac7c2f816322b9293a"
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
