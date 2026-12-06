class Agyctl < Formula
  desc "Manage multiple Google Antigravity accounts (CLI, App, IDE, and SDK)"
  homepage "https://github.com/Sawmills/agyctl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/agyctl/releases/download/v0.1.0/agyctl_v0.1.0_Darwin_arm64.tar.gz"
      sha256 "99f549609d2e698d30a5c84c4d3aadb5708b31ba25dc8290cdd3a8625e3083d5"
    else
      url "https://github.com/Sawmills/agyctl/releases/download/v0.1.0/agyctl_v0.1.0_Darwin_x86_64.tar.gz"
      sha256 "3a8511e2e3690bd4045df6ae8213f3b747d3d52818d0876796e9ac1047b1b2f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.1.0/agyctl_v0.1.0_Linux_arm64.tar.gz"
      sha256 "66975ba59dcd5b3d5c1b9f1ae59a9dc5e8319ebabde3204663fb10bf4dd89180"
    end
    on_intel do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.1.0/agyctl_v0.1.0_Linux_x86_64.tar.gz"
      sha256 "bd95acc8c3c611c9fe2ffb3cc2361424de5696567ae1f7869d400081c77ce133"
    end
  end

  def install
    bin.install "agyctl", "agyctl-central"
    generate_completions_from_executable(bin/"agyctl", "completions")
  end

  test do
    help = shell_output("#{bin}/agyctl --help")
    assert_match "Usage:", help
    assert_match "agyctl", help
    server_help = shell_output("#{bin}/agyctl-central --help")
    assert_match "agyctl-central", server_help
    assert_path_exists bash_completion/"agyctl"
    assert_path_exists zsh_completion/"_agyctl"
    assert_path_exists fish_completion/"agyctl.fish"
  end
end
