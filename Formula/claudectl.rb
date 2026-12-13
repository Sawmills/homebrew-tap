class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.61/claudectl_v0.1.61_Darwin_arm64.tar.gz"
      sha256 "b28db1649bef7610366acb70640936b16a95a5c444e1458e2b1a47c25b40632f"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.61/claudectl_v0.1.61_Darwin_x86_64.tar.gz"
      sha256 "87b9f4c0d3e08b2cadb59df940156551f11db9773216f55357d0c198a0e36445"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.61/claudectl_v0.1.61_Linux_arm64.tar.gz"
      sha256 "a613e04f0acc3b5aef507a81584a922b034f6a7ae89dc6098e5a0bb5cbc43b8c"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.61/claudectl_v0.1.61_Linux_x86_64.tar.gz"
      sha256 "0c9033c3701a70421a022f5d31765da189b940bef971ddfcf30da6237bea686d"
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
