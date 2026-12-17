class Agyctl < Formula
  desc "Manage multiple Google Antigravity accounts via unmodified agy CLI"
  homepage "https://github.com/Sawmills/agyctl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.3/agyctl_v0.3.3_Darwin_arm64.tar.gz"
      sha256 "2127381d9ab56398e082ab7c5f3ef88ab25b4fa7158f6df4ebd175188e55b6a9"
    else
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.3/agyctl_v0.3.3_Darwin_x86_64.tar.gz"
      sha256 "80a558f419dbe6402a3e3f6461d003e6b5bc9b59f4170c3f3d2c87e41bf2807c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.3/agyctl_v0.3.3_Linux_arm64.tar.gz"
      sha256 "5c45db82356af15ff1f4ced67d74a28eb16dd247ee062c4488164eb58e375e0f"
    end
    on_intel do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.3/agyctl_v0.3.3_Linux_x86_64.tar.gz"
      sha256 "13dc0c43b61496af0b32215b2b426762048a499dd6cd96478755cb764d0d020a"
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
