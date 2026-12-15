class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.64/claudectl_v0.1.64_Darwin_arm64.tar.gz"
      sha256 "875a3a53e4b00b63d6bbff1bd382a864b132dcc3fb516da58ccfb1ef8b50a8c4"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.64/claudectl_v0.1.64_Darwin_x86_64.tar.gz"
      sha256 "5ea6a2d8c2fbc72d28ef219e267e2f5369cb7c1ba955d449ea52e19ea1713425"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.64/claudectl_v0.1.64_Linux_arm64.tar.gz"
      sha256 "811f25f9c4816a6fcc5e77a234f6e6f64ca07eaea6346c4e1ef7eb10e40b4cd6"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.64/claudectl_v0.1.64_Linux_x86_64.tar.gz"
      sha256 "d9706b4f463b9dcc67014fd5c9fc3f4b003cac63a64a10ba96308f359b80f4a6"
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
