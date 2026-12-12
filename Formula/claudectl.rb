class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.59/claudectl_v0.1.59_Darwin_arm64.tar.gz"
      sha256 "93c7396e32b49b7e19c31030869e23e376c2cc259a370e8441952a928129d122"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.59/claudectl_v0.1.59_Darwin_x86_64.tar.gz"
      sha256 "dfb36081b951ca6ad6bf0216e2c6bce4053fb7812394be1496f37d8d2e8afc19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.59/claudectl_v0.1.59_Linux_arm64.tar.gz"
      sha256 "57529d7af3f2d223c9781163850fc6a9d2bdcf515eaf20b4558f200b4caf5fd4"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.59/claudectl_v0.1.59_Linux_x86_64.tar.gz"
      sha256 "fb85840e8fabbdd643f753e1f48b1428a2a2f22060574d2ba2b6a242c2d63028"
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
