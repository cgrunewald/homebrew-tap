class Sr < Formula
  desc "Run Claude Code, Codex, Antigravity and Grok across accounts"
  homepage "https://github.com/cgrunewald/sr"
  url "https://github.com/cgrunewald/sr/archive/refs/tags/v0.7.3.tar.gz"
  sha256 "9537854daae865f6ac9fd900b3bc70147430e0bf42e1adcdbe0e45fb5bde436d"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "."
    generate_completions_from_executable(bin/"sr", "completion")
  end

  test do
    ENV["SR_HOME"] = testpath/".sr"
    # Exercise discovery without installing CLIs or contacting providers.
    ENV["SR_ANTIGRAVITY_BIN"] = "/usr/bin/true"
    ENV["SR_GROK_BIN"] = "/usr/bin/true"
    accounts = JSON.parse(shell_output("#{bin}/sr status --cached --json"))
    assert_equal %w[antigravity claude codex grok], accounts.map { |account| account.fetch("provider") }.sort
    assert_equal ["default"], accounts.map { |account| account.fetch("account") }.uniq
    assert_match "login", shell_output("#{bin}/sr _complete lo")
    assert_path_exists fish_completion/"sr.fish"
  end
end
