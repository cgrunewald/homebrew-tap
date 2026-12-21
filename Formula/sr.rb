class Sr < Formula
  desc "Run Claude Code and Codex across multiple accounts"
  homepage "https://github.com/cgrunewald/sr"
  url "https://github.com/cgrunewald/sr/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "7331cf732de4dd3d80e6cf8f525657bb6407d10357d95eae62c35df1d8bf99ef"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "."
  end

  test do
    ENV["SR_HOME"] = testpath/".sr"
    accounts = JSON.parse(shell_output("#{bin}/sr status --json"))
    assert_equal %w[claude codex], accounts.map { |account| account.fetch("provider") }.sort
    assert_equal ["default"], accounts.map { |account| account.fetch("account") }.uniq
  end
end
