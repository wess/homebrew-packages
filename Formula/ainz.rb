class Ainz < Formula
  desc "Terminal-native agent harness and session multiplexer"
  homepage "https://wess.io/ainz/"
  url "https://github.com/wess/ainz/releases/download/v0.19.0/ainz-0.19.0-aarch64-apple-darwin.tar.gz"
  sha256 "ea8887eea4ec642d31b2b60d7507d09842c23458298074fc6ac8eb7a1f205aa2"
  license "MIT"

  depends_on "ripgrep"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/wess/ainz/releases/download/v0.19.0/ainz-0.19.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6288425cdfc078d6003a48fe870a96514eb49d51de0bfe59962e75ff763c1779"
    end
    on_intel do
      url "https://github.com/wess/ainz/releases/download/v0.19.0/ainz-0.19.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f2586bb58c4b7f76297f286385969a165aa2393a25cefabb1dd1e05e000e3ab"
    end
  end

  def install
    bin.install "ainz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ainz --version")
  end
end
