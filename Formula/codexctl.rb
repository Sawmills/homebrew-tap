class Codexctl < Formula
  desc "Manage multiple OpenAI Codex CLI accounts"
  homepage "https://github.com/Sawmills/codexctl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.66/codexctl_v0.1.66_Darwin_arm64.tar.gz"
      sha256 "6c459de8b1af3e141b3d9cc2a41fb7b3eacfccb50eedc0f68a29d72c5c8ec831"
    else
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.66/codexctl_v0.1.66_Darwin_x86_64.tar.gz"
      sha256 "8cdab7945c1952e2424849c2936120956219e0ee7d457f0028410af764f03191"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.66/codexctl_v0.1.66_Linux_arm64.tar.gz"
      sha256 "86dbeb17b22396bdb24e812db3d2357a1882e4a469bfbc98556689a2825a71ac"
    end
    on_intel do
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.66/codexctl_v0.1.66_Linux_x86_64.tar.gz"
      sha256 "9ac56edb07123600e761160937e166146d194acdcc1ad6ef0db08f0b0f17c959"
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
