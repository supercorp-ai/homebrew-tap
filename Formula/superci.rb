# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.24.0.tgz"
      sha256 "7fb013b48440e4eb87c154f4aad96c1170ae4683918ad44ef8c7523a06823713"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.24.0.tgz"
      sha256 "791739caff7f814a42b9ba8a9fb13171ce97abe46063aee03652e09c2ccc9bf3"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.24.0.tgz"
      sha256 "3080efaab7016c7b074b042cbad26b8884f74f3fe794fe840571bcd560375da0"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.24.0.tgz"
      sha256 "297551a43dbae300ee1fad0570d3d2797fc2b315fbe655159a560b395e273e9a"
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
