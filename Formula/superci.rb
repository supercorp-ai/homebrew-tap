# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.26.0.tgz"
      sha256 "f1dfded781e06998a799f4bcebb583ba7a33e1db472e863af40319997126c82d"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.26.0.tgz"
      sha256 "e354aa2899c9bd5e0acbd768a6b350576c525f77c34cd2f387dd4b3d90a832da"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.26.0.tgz"
      sha256 "c031aa77662c720da7477a5e2a25268a01cf99263a3e71826d48ed4e01845929"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.26.0.tgz"
      sha256 "fdbeae2b2867b394ce7ad4e4e0e9272a94f0f4f78f1b3de32d1613fb2c608abd"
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
