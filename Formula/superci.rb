# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.23.2.tgz"
      sha256 "c8d8684405ca76d02312ce40f74e68f658d39585e5b96314a592cd9d909bd64a"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.23.2.tgz"
      sha256 "eb90a1c5a29d5e410525ecda13e961acf8266737218398050498d91fa00e7065"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.23.2.tgz"
      sha256 "3e9f7dd1e0884945844f06ba5065b3daa0cfd18e7f827e099e5a798231af01dc"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.23.2.tgz"
      sha256 "3731e45f6ab31501666d83edf61151e9eeb8383b27921dd7081899cb4d5e9beb"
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
