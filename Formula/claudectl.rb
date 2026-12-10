class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.58/claudectl_v0.1.58_Darwin_arm64.tar.gz"
      sha256 "afe906bd313913311552f0cd2de56e15d219d46dec1edd285addc684dcfe154e"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.58/claudectl_v0.1.58_Darwin_x86_64.tar.gz"
      sha256 "cf245812d8aabadf422073c4299de66cdee3c29283521f4a184b523d1c52f10c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.58/claudectl_v0.1.58_Linux_arm64.tar.gz"
      sha256 "9f3014bee4737bad3c3cdfb733abb93aebdc628e07ffe9b75105d931d8c6fad5"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.58/claudectl_v0.1.58_Linux_x86_64.tar.gz"
      sha256 "8f3f38dd3343d4cc4fc01ca7b92bd669c2f1b03923660aa5d27ad1a674060ccc"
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
