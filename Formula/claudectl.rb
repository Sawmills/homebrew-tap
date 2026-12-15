class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.66/claudectl_v0.1.66_Darwin_arm64.tar.gz"
      sha256 "19dc2c02ec5d1dd809eae5d9f0646e1f0a3c5228d46c3700b9addaa7a2608557"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.66/claudectl_v0.1.66_Darwin_x86_64.tar.gz"
      sha256 "d3120dd6b81500f9ac9d7401d4b1ff7b31494e5e8343ccef13689db628bfecac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.66/claudectl_v0.1.66_Linux_arm64.tar.gz"
      sha256 "6ef41e0b386f68fb39525b3c452c261b687950f98fec3dea42191774d94df1ef"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.66/claudectl_v0.1.66_Linux_x86_64.tar.gz"
      sha256 "22d466407ed0775af6837c93c9d847dd43dbc13576d04ad6aac232bd445ad662"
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
