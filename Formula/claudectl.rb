class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.65/claudectl_v0.1.65_Darwin_arm64.tar.gz"
      sha256 "10cdacf98308586fd556a0626934dc0c72643efe8ccdeb003a93933ff4b37b55"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.65/claudectl_v0.1.65_Darwin_x86_64.tar.gz"
      sha256 "63f7846dc91b4006cc273ee795277675d03472a0a25e883fa80b36e85d8c6a28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.65/claudectl_v0.1.65_Linux_arm64.tar.gz"
      sha256 "0f0a86d539388659f2a171e6ee99616592e193286d1a9516ad65d6f9eafdffd6"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.65/claudectl_v0.1.65_Linux_x86_64.tar.gz"
      sha256 "5c8a7df2ad222b9f138ed1101ce30b0baab251766ac9fce10040877af3dfaa98"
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
