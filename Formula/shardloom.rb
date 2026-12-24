class Shardloom < Formula
  desc "Unified data processing engine technical preview"
  homepage "https://shardloom.io"
  url "https://github.com/depsilon/shardloom/releases/download/v1.4.0/shardloom-c8ee9e8fa26d-source.tar.gz"
  sha256 "d70603de8c2171fc84f5a83bbc55d8b7b490e1a7179829e3387f4c87f292c1a6"
  license "Apache-2.0"
  head "https://github.com/depsilon/shardloom.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "shardloom-cli"), "--features", "release-user-surfaces"
  end

  test do
    assert_match "shardloom #{version}", shell_output("#{bin}/shardloom --version")
    assert_match "fallback execution: disabled", shell_output("#{bin}/shardloom status")
  end
end
