class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.68/claudectl_v0.1.68_Darwin_arm64.tar.gz"
      sha256 "1557ce46ffc6367f741968a91120ae73f701a2de2351aaba2a26833fa9f1095a"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.68/claudectl_v0.1.68_Darwin_x86_64.tar.gz"
      sha256 "8d191b008dda1ba0a9412f1569d19dc62b8f135cd25ca223b3798313c50e465c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.68/claudectl_v0.1.68_Linux_arm64.tar.gz"
      sha256 "2fba2e370ea034c60c6f5d555cc4d7098a9bb37f50e9e2a7ea45c00e17756eae"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.68/claudectl_v0.1.68_Linux_x86_64.tar.gz"
      sha256 "936a3b580ad9a4c91b065889e5848d42de5418bfddc95fe8cc0b5e751d5704f2"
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
