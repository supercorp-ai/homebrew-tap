# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.34.0.tgz"
      sha256 "ec4771cf757a24f97a112e27279b81b8db811039bf9c7930202a3e143dfabca1"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.34.0.tgz"
      sha256 "f00a929805330341e769e79fa3940e85fd7cd088e99bc6195f4d58b948fe6e87"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.34.0.tgz"
      sha256 "4337da662cd771f0b87aea4defd7a8fc5bc03a2b6d86b6f3c2a17d824fbd5ec1"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.34.0.tgz"
      sha256 "077806de5deac21f99fda8ab445b5ba0b02aad9ab3d9efa7ae7d224c452a34f1"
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
