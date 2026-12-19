class Codexctl < Formula
  desc "Manage multiple OpenAI Codex CLI accounts"
  homepage "https://github.com/Sawmills/codexctl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.69/codexctl_v0.1.69_Darwin_arm64.tar.gz"
      sha256 "d1c62c080d1ce7855a1b4ab32db7365d3e8d62f5405f938f03f97118acd2d707"
    else
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.69/codexctl_v0.1.69_Darwin_x86_64.tar.gz"
      sha256 "f0b11bd2feea42072579aa6ef1f68d8d09e01fcd59db602ec9e8eb0196f21502"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.69/codexctl_v0.1.69_Linux_arm64.tar.gz"
      sha256 "6436da8edf8c1bd6b2569f0719963b9131a8440e1dbf9d813a1716e4bc6ba835"
    end
    on_intel do
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.69/codexctl_v0.1.69_Linux_x86_64.tar.gz"
      sha256 "c733cfcf161efee0e478f0d74ef95900f79412ab36fd330582b941cb7a353036"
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
