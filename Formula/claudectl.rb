class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.74/claudectl_v0.1.74_Darwin_arm64.tar.gz"
      sha256 "8a0d510bf225ef3c05394f37fa7613b8fffc5cc43c768a1b1a3fa4b434d9eda5"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.74/claudectl_v0.1.74_Darwin_x86_64.tar.gz"
      sha256 "7f84ed76d52af1f952c491ddbbc8ce472db7a260b3536c06e2e441ca563f5491"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.74/claudectl_v0.1.74_Linux_arm64.tar.gz"
      sha256 "d55cbb827a1fbaad064b152bb5ed9319c35eb85ae3fc650d5413e99648384237"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.74/claudectl_v0.1.74_Linux_x86_64.tar.gz"
      sha256 "d31a7ea0f6ddc657a2eab7bf697f0bbabea0e148bb50af270bb4433fec966261"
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
