class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.71/claudectl_v0.1.71_Darwin_arm64.tar.gz"
      sha256 "018da1bfee1d15dd3a7e28ff0d53a116387c92375c8edbafbd29c700c2273a4f"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.71/claudectl_v0.1.71_Darwin_x86_64.tar.gz"
      sha256 "a05aed112187f01f865641b6e162b6f5579050e3e1aa1051c819c5cb31ed509e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.71/claudectl_v0.1.71_Linux_arm64.tar.gz"
      sha256 "db379ce7b5f7b3951a13f49bdaa51b2e4a2dc054c1bb4a19c7e64898ee360fc6"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.71/claudectl_v0.1.71_Linux_x86_64.tar.gz"
      sha256 "6552ca387ae63fc41c97ac008585cca5b7c18b7c2723595b44bd980c963bba3e"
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
