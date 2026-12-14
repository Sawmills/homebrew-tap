class Codexctl < Formula
  desc "Manage multiple OpenAI Codex CLI accounts"
  homepage "https://github.com/Sawmills/codexctl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.68/codexctl_v0.1.68_Darwin_arm64.tar.gz"
      sha256 "4b617c6bd2ee8a9a3966166e34566cbad42478b34b64af903baf9fd387a92fd4"
    else
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.68/codexctl_v0.1.68_Darwin_x86_64.tar.gz"
      sha256 "da667269b1264a82f0e901b6f198fc6f51e29b0325d515282a8298333aecde2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.68/codexctl_v0.1.68_Linux_arm64.tar.gz"
      sha256 "8a108620a4122e898a720a53c6ee45d375ab568123d22bab38e80eabbe26eec0"
    end
    on_intel do
      url "https://github.com/Sawmills/codexctl/releases/download/v0.1.68/codexctl_v0.1.68_Linux_x86_64.tar.gz"
      sha256 "2a3c293b77dc4de30fc74923ef408da75613ae18b5ef1d4a617b2b8a8b5fc167"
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
