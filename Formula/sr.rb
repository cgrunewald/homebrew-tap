class Sr < Formula
  desc "Run Claude Code, Codex, Antigravity and Grok across accounts"
  homepage "https://github.com/cgrunewald/sr"
  url "https://github.com/cgrunewald/sr/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "5aac4a81a33c1629318d88dd5486267b15925c88762a293ebdfbf0819395d635"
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
