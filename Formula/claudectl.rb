class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.57/claudectl_v0.1.57_Darwin_arm64.tar.gz"
      sha256 "5948ef1cda614e30279dfc8c3f785928099282f6aea35fdca5f03e7603e2f3ef"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.57/claudectl_v0.1.57_Darwin_x86_64.tar.gz"
      sha256 "45d761cec1a394a10ba725ca496725a329608a28f383993a1c3ab6033d613df1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.57/claudectl_v0.1.57_Linux_arm64.tar.gz"
      sha256 "33223bde01ba52ffdcef7953ae9800c437bc0e9c46b73282eedb684f646680ea"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.57/claudectl_v0.1.57_Linux_x86_64.tar.gz"
      sha256 "c0fd35ed1d1458a13ce66b8bd578d9b2aded195069b348b178d937b45a82b8b2"
    end
  end

  def install
    bin.install "claudectl"
    generate_completions_from_executable(bin/"claudectl", "completions")
  end

  test do
    help = shell_output("#{bin}/claudectl --help")
    assert_match "Usage:", help
    assert_match "claudectl", help
    assert_path_exists bash_completion/"claudectl"
    assert_path_exists zsh_completion/"_claudectl"
    assert_path_exists fish_completion/"claudectl.fish"
  end
end
