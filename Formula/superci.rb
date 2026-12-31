# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.33.1.tgz"
      sha256 "7c0be4a05ae3f5c23fbedc854c7554f64b2949850211eb48d35bb76226ef96ec"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.33.1.tgz"
      sha256 "b0e81510cd44aab89b9655cf5b2d0b83674a2874dcbf0e68da7fdcb0f9bf44ab"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.33.1.tgz"
      sha256 "3cc55a0b3f0d7265ef06412b551954cefd30f03ae40355ae91db1478201e1e81"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.33.1.tgz"
      sha256 "4d3db3937bcfbbabb3da3f2ce7dce58ca65470b4a7929f381828fcb9d9645f77"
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
