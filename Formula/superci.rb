# Written by scripts/brew-formula.sh in supercorp-ai/superci at each release. Not edited by hand.
class Superci < Formula
  desc "GitHub Actions and GitLab CI jobs on your own AWS, Cloudflare and Modal"
  homepage "https://superci.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-darwin-arm64/-/cli-darwin-arm64-0.30.0.tgz"
      sha256 "d992d4ed261ecd2f305e50b5b281cb62971b2d935019bd340f22e4a0595f4996"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-darwin-x64/-/cli-darwin-x64-0.30.0.tgz"
      sha256 "b01925599e6628a1555d2d04d5b57799fc757763a7266931e1c2cd92eac35a95"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@superci/cli-linux-arm64/-/cli-linux-arm64-0.30.0.tgz"
      sha256 "b89a9fa97983bc86c598305a467edc2e106f5a83d27b152d630bb14a8dd9f856"
    end

    on_intel do
      url "https://registry.npmjs.org/@superci/cli-linux-x64/-/cli-linux-x64-0.30.0.tgz"
      sha256 "f9a10ba869950999537ac849e2a232f3f5733ba68185913839e7457402b0cf40"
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
