class Sr < Formula
  desc "Run Claude Code and Codex across multiple accounts"
  homepage "https://github.com/cgrunewald/sr"
  url "https://github.com/cgrunewald/sr/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "a2dd0945337b076bcb4abab2bd5bafd96cde460137d74247e7764a84b93afeff"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "."
  end

  test do
    ENV["SR_HOME"] = testpath/".sr"
    accounts = JSON.parse(shell_output("#{bin}/sr status --cached --json"))
    assert_equal %w[claude codex], accounts.map { |account| account.fetch("provider") }.sort
    assert_equal ["default"], accounts.map { |account| account.fetch("account") }.uniq
  end
end
