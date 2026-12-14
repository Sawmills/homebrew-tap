class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.63/claudectl_v0.1.63_Darwin_arm64.tar.gz"
      sha256 "4fd5b85fde17b637165f0f377517b32156296e47b5f3529b396b2ef056c2def7"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.63/claudectl_v0.1.63_Darwin_x86_64.tar.gz"
      sha256 "b440dc6eabec5740ebd97461896cbc8fa829506fcf5e588f7236e4ccc5422f65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.63/claudectl_v0.1.63_Linux_arm64.tar.gz"
      sha256 "9562edff3663d68ed5510a001157c697ba192f40a0fec58686673bdfb4a60aa2"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.63/claudectl_v0.1.63_Linux_x86_64.tar.gz"
      sha256 "be1c1648bff03f488131b7b6ee5b5ae9438face8cc4b97fcb158944884a757c2"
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
