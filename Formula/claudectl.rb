class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.62/claudectl_v0.1.62_Darwin_arm64.tar.gz"
      sha256 "da90db3e8dd4b09b50acbe952098cd8e8d7bae8520dfc4f2c0c234be61a041ef"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.62/claudectl_v0.1.62_Darwin_x86_64.tar.gz"
      sha256 "cf8b39761fed063e1b829adbe500bdcf0dc227b51578643444a8a6bdd8140a3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.62/claudectl_v0.1.62_Linux_arm64.tar.gz"
      sha256 "0daa20b978c654ea866e5540701bd47c7aae92f929680bca5e86dd034d226359"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.62/claudectl_v0.1.62_Linux_x86_64.tar.gz"
      sha256 "c5b940030fd7f8d6520c07ff4855f1aa52f37df862d2681f7f16c5be9f93fb9e"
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
