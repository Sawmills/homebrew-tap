class Codexctl < Formula
  desc "Manage multiple OpenAI Codex CLI accounts"
  homepage "https://github.com/Sawmills/codexctl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.67/codexctl_v0.1.67_Darwin_arm64.tar.gz"
      sha256 "e05ea1e21dcb5a9fca710ae8999a779b67a4910eaee66f2e57e28e3cce2fe32d"
    else
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.67/codexctl_v0.1.67_Darwin_x86_64.tar.gz"
      sha256 "8c1fb223dbd2db3fdda799f677978ed93d76b97a284597890a1b5d55c8073ef3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.67/codexctl_v0.1.67_Linux_arm64.tar.gz"
      sha256 "25d6853d62dd5c74cb371f79ce2f61f2f107d361a457f84ff577e4ef33b0e367"
    end
    on_intel do
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.67/codexctl_v0.1.67_Linux_x86_64.tar.gz"
      sha256 "3de8999d42bd1763f862f0880d5c614130752820968d49eb4e39c25963aef98b"
    end
  end

  def install
    bin.install "codexctl", "codexctl-central"
    generate_completions_from_executable(bin/"codexctl", "completions")
  end

  test do
    help = shell_output("#{bin}/codexctl --help")
    assert_match "Usage:", help
    assert_match "codexctl", help
    server_help = shell_output("#{bin}/codexctl-central --help")
    assert_match "Serve the account API", server_help
    assert_path_exists bash_completion/"codexctl"
    assert_path_exists zsh_completion/"_codexctl"
    assert_path_exists fish_completion/"codexctl.fish"
  end
end
