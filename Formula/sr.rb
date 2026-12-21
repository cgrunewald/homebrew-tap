class Sr < Formula
  desc "Run Claude Code, Codex, Antigravity and Grok across accounts"
  homepage "https://github.com/cgrunewald/sr"
  url "https://github.com/cgrunewald/sr/archive/refs/tags/v0.5.1.tar.gz"
  sha256 "6343e2773a7d6b42600b05a9e2ceae341d8a234b44419e95f7bb92ecf6fd8a94"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "."
  end

  test do
    ENV["SR_HOME"] = testpath/".sr"
    # Exercise discovery without installing CLIs or contacting providers.
    ENV["SR_ANTIGRAVITY_BIN"] = "/usr/bin/true"
    ENV["SR_GROK_BIN"] = "/usr/bin/true"
    accounts = JSON.parse(shell_output("#{bin}/sr status --cached --json"))
    assert_equal %w[antigravity claude codex grok], accounts.map { |account| account.fetch("provider") }.sort
    assert_equal ["default"], accounts.map { |account| account.fetch("account") }.uniq
  end
end
