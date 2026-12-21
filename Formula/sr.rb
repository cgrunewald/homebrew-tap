class Sr < Formula
  desc "Run Claude Code and Codex across multiple accounts"
  homepage "https://github.com/cgrunewald/sr"
  url "https://github.com/cgrunewald/sr/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "27c37c7d46e62f02f39ab858aef156fae3f533a39e26af1a6eb24b554d3e5683"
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
