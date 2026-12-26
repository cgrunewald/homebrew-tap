class HomelabCli < Formula
  include Language::Python::Shebang

  desc "Manage Proxmox VMs and other Linux machines over SSH"
  homepage "https://github.com/cgrunewald/homelab-cli"
  url "https://github.com/cgrunewald/homelab-cli/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "0cd8dd800e3a49d2b21c0f803fa454320ecf9b8f147702fa459bc3c602f0616b"
  license "MIT"

  # lab asks sr which Claude accounts this computer has.
  depends_on "cgrunewald/tap/sr"
  depends_on "python@3.14"

  uses_from_macos "rsync"

  conflicts_with "lab", because: "both install a `lab` binary"

  def install
    rewrite_shebang detected_python_shebang, "lab"
    bin.install "lab"
    generate_completions_from_executable(bin/"lab", "completion", shells: [:bash, :fish])
    # The script is made for eval in ~/.zshrc. As a file that zsh loads on the
    # first Tab, it needs the tag, and must also answer that Tab.
    script = Utils.safe_popen_read(bin/"lab", "completion", "zsh")
    (buildpath/"_lab").write "#compdef lab\n#{script}_lab \"$@\"\n"
    zsh_completion.install "_lab"
  end

  test do
    ENV["LAB_CONFIG"] = testpath/"config.json"
    assert_match version.to_s, shell_output("#{bin}/lab --version")
    # There are no nodes to talk to here.
    (testpath/"config.json").write('{"nodes": [], "vm_user": "me"}')
    assert_match "no nodes configured", shell_output("#{bin}/lab ls 2>&1", 1)
  end
end
