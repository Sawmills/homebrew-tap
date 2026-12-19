class Claudectl < Formula
  desc "Manage multiple Claude Code accounts"
  homepage "https://github.com/Sawmills/claudectl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.72/claudectl_v0.1.72_Darwin_arm64.tar.gz"
      sha256 "48a59d621c6a00dc67c91f8a607e8cce561aa45947e56d3c2da171619f325fda"
    else
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.72/claudectl_v0.1.72_Darwin_x86_64.tar.gz"
      sha256 "7963faf69cae2bef53f08265b1daefcf2c146c0052bcbc548a4bdd20742ea187"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.72/claudectl_v0.1.72_Linux_arm64.tar.gz"
      sha256 "f256e6c203533cdc2329855c681bec231ade77067fb9bdd6a3602951615ef3ab"
    end
    on_intel do
      url "https://github.com/Sawmills/claudectl/releases/download/v0.1.72/claudectl_v0.1.72_Linux_x86_64.tar.gz"
      sha256 "e7b81a748f5a48e04f4fa3555924f3739d9660f51b35f1c00dcbdb8570e20c30"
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
