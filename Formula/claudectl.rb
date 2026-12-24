class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.73/claudectl_v0.1.73_Darwin_arm64.tar.gz"
      sha256 "822d5b289d6ade8eea228f988f7c4e09360f1859b69381f9b7244494b6716ed7"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.73/claudectl_v0.1.73_Darwin_x86_64.tar.gz"
      sha256 "c18f68ca3bd47cc0ca9df8681757318beec3ba332b3c8ba15723e5f49f8a6292"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.73/claudectl_v0.1.73_Linux_arm64.tar.gz"
      sha256 "f1410cc3b19d7c42efe553d2a62cf736905b245f3e271f4bb43dcc577a9ecceb"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.73/claudectl_v0.1.73_Linux_x86_64.tar.gz"
      sha256 "25258193b5f211bacba4bb32dc97db2e2a5dadb63d2ad0c40d7881e4ed6eec7d"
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
