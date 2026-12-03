class Codexctl < Formula
  desc "Manage multiple OpenAI Codex CLI accounts"
  homepage "https://github.com/Sawmills/codexctl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.65/codexctl_v0.1.65_Darwin_arm64.tar.gz"
      sha256 "4074ebede15a1039a10c5de2ba5b4b67c2c079634c2232964b869f3813826696"
    else
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.65/codexctl_v0.1.65_Darwin_x86_64.tar.gz"
      sha256 "4e74ed9a78bebb504c46071e8dad4fbd0d02b123fe3117155cfdb6774b1a6b8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.65/codexctl_v0.1.65_Linux_arm64.tar.gz"
      sha256 "43e42802385d73b4e26678fc1eb279b2bfdcb6fb1aad5c64a82955a402a4c961"
    end
    on_intel do
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.65/codexctl_v0.1.65_Linux_x86_64.tar.gz"
      sha256 "13a5f04fd6e784ca4adb444de7d7dddbd50b7a09c0ab0ccd521fe1b229769b60"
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
