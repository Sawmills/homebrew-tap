class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.75/claudectl_v0.1.75_Darwin_arm64.tar.gz"
      sha256 "95300f06df29b2f53ddc443cb31dde29001ca90b91e2bb95ce092642106c2547"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.75/claudectl_v0.1.75_Darwin_x86_64.tar.gz"
      sha256 "3a5db5fccb9faa2ba0c2e7c46511da3e3a35e426b1aa9ea600515d052fac980b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.75/claudectl_v0.1.75_Linux_arm64.tar.gz"
      sha256 "d35cf750ec5b880744fc1893224f26ac7be72622fd69d3364147535f551a0832"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.75/claudectl_v0.1.75_Linux_x86_64.tar.gz"
      sha256 "4bc1192fa49a87ab854a4084d6297421592d68e27ac837495f09d924d2721ae7"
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
