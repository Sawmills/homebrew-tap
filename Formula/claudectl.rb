class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.67/claudectl_v0.1.67_Darwin_arm64.tar.gz"
      sha256 "c0fcefb85afbf47011c04a99307a9165cdae37338d734e8c2a8004fbaf65f98d"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.67/claudectl_v0.1.67_Darwin_x86_64.tar.gz"
      sha256 "0fa548103f16259911429cc93ac6a21f38b8c6a8452d4efe14cbd16ad61318bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.67/claudectl_v0.1.67_Linux_arm64.tar.gz"
      sha256 "ed147ea13ddcfbeeeb6d5969f709e60e5965cd485266819be048795caa20f23a"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.67/claudectl_v0.1.67_Linux_x86_64.tar.gz"
      sha256 "56a8ca75ccdc4f903b753de0e19aee862a281d911227c696f11f56fbef57c975"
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
