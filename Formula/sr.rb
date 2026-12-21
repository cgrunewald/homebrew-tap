class Sr < Formula
  desc "Run Claude Code and Codex across multiple accounts"
  homepage "https://github.com/cgrunewald/sr"
  url "https://github.com/cgrunewald/sr.git",
      tag:      "v0.1.0",
      revision: "ef7c7b5360d838b0d8cfbaa6b2bc15cf150db9de"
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
