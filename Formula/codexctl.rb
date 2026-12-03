class Codexctl < Formula
  desc "Manage multiple OpenAI Codex CLI accounts"
  homepage "https://github.com/Sawmills/codexctl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.64/codexctl_v0.1.64_Darwin_arm64.tar.gz"
      sha256 "8f74a75b57cfae8a0c75620d2c717a2f04128d5be976454d868172485633c804"
    else
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.64/codexctl_v0.1.64_Darwin_x86_64.tar.gz"
      sha256 "41963371cea54c9110bc1775e31d9b3d34125b35af97f3a180bd913f9cc96a9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.64/codexctl_v0.1.64_Linux_arm64.tar.gz"
      sha256 "94697bf2ba30ad4439ea6a36fd84d787d6f9d7a8b2e6790c9503013a5128fea5"
    end
    on_intel do
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.64/codexctl_v0.1.64_Linux_x86_64.tar.gz"
      sha256 "16016b289ac9411eac8a1a893f04e40601cc231269ee4c8a45257c71be6abd24"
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
