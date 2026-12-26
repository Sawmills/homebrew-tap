class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.76/claudectl_v0.1.76_Darwin_arm64.tar.gz"
      sha256 "95bcdc9fc31559e6be0f3febbae191d89119df0c04beede0d69752a7b6efe8a9"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.76/claudectl_v0.1.76_Darwin_x86_64.tar.gz"
      sha256 "f1ab7c61abe544c7788d4e0b9f0b0dd8353f0fc9c946b8975749209bddc41eb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.76/claudectl_v0.1.76_Linux_arm64.tar.gz"
      sha256 "2826e26045504e41d69790138437edd3ae046148c492ab3e3acb7a0a44c00829"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.76/claudectl_v0.1.76_Linux_x86_64.tar.gz"
      sha256 "7913a477585fa96dcf50d6ba7fdba3778f9d06207f25b9671a1f33f29bcc22a7"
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
