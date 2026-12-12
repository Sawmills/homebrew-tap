class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.60/claudectl_v0.1.60_Darwin_arm64.tar.gz"
      sha256 "5ecdf00629b6a79212639420a53640bbb9057e5f7ae0f04c007c3c8cdd5b5711"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.60/claudectl_v0.1.60_Darwin_x86_64.tar.gz"
      sha256 "67a2b921fc82342f3b3140841e18aec7ee637cc4751516f1c09b8e75af5a7a25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.60/claudectl_v0.1.60_Linux_arm64.tar.gz"
      sha256 "c942c0a66731715927a6b271a5cab426392bd4b5e8ad0624e0d12d5d04d78765"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.60/claudectl_v0.1.60_Linux_x86_64.tar.gz"
      sha256 "fb9cc1c8f1f2021d0d248a35c82e6da726e831218eed39268f8ceb56aaee40dd"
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
