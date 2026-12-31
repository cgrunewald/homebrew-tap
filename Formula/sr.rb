class Sr < Formula
  desc "Run Claude Code, Codex, Antigravity and Grok across accounts"
  homepage "https://github.com/cgrunewald/sr"
  url "https://github.com/cgrunewald/sr/archive/refs/tags/v0.7.2.tar.gz"
  sha256 "3ddf7a8a5c9af7f5e6fa2486806cab9e116c5cc299dd4321e6eefa4dfbff6954"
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
