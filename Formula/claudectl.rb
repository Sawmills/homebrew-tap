class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.70/claudectl_v0.1.70_Darwin_arm64.tar.gz"
      sha256 "1f83d5602fee6bd463c7301034a7e7814669d5263524d6d326299c2ca8fcd1ad"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.70/claudectl_v0.1.70_Darwin_x86_64.tar.gz"
      sha256 "f2f0016c02ed171f48a44c6e1856399f2502acf92f374d91a43d96e8512191be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.70/claudectl_v0.1.70_Linux_arm64.tar.gz"
      sha256 "a07a51c5a2f0dce257d06c61da08aaf79d309202a924a5fb04b5a8c730164571"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.70/claudectl_v0.1.70_Linux_x86_64.tar.gz"
      sha256 "5e584ab6f5bb2fe6dacb05be0e98cc183883500a6ceb17415ce7bb6445eddea4"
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
