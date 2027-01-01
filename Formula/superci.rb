# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.35.0.tgz"
      sha256 "22623e44a74ad8dc8559d490199f917079ef55b2fec0327857e519031655d5bf"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.35.0.tgz"
      sha256 "33939ab6db6931ca80ad6079dd15f8c2eddbbe0cb6f874e2db80c2a6b38a55d1"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.35.0.tgz"
      sha256 "189019c29d8d66d4c622ecf049a23c130bb8858225430bde0829b8a787db9a7c"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.35.0.tgz"
      sha256 "8b82e865fd187987935a0ac237429b5589daa6033884b9e7b9047987dd651a0a"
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
