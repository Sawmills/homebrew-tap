class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.69/claudectl_v0.1.69_Darwin_arm64.tar.gz"
      sha256 "27c86ed549dd6dee34cbddb3cd66df4cb943bc43833ea33aae0ff666c5b34cdf"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.69/claudectl_v0.1.69_Darwin_x86_64.tar.gz"
      sha256 "1599752e08c2be49d8c31ee534a65177350f9ffa36a5147c1e5d4918f71530fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.69/claudectl_v0.1.69_Linux_arm64.tar.gz"
      sha256 "87a128061a40b19731c78a411675381d0b880f72057cd33d789af5578d4a34d2"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.69/claudectl_v0.1.69_Linux_x86_64.tar.gz"
      sha256 "946e66582dd9c72eae34aa38b68ab2304b97aeb5e13340130833bf2a236debb0"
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
