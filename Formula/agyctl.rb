class Agyctl < Formula
  desc "Manage multiple Google Antigravity accounts via unmodified agy CLI"
  homepage "https://github.com/Sawmills/agyctl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.0/agyctl_v0.3.0_Darwin_arm64.tar.gz"
      sha256 "87c4905c8141ed1276a73d68405142cdca6c0ad0fe7b3b461629ac5b078c0580"
    else
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.0/agyctl_v0.3.0_Darwin_x86_64.tar.gz"
      sha256 "5787d0ea2cafebf67cc5a8cccb08d460efbc373bc2bb8c7bef3cab8946e6b372"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.0/agyctl_v0.3.0_Linux_arm64.tar.gz"
      sha256 "7df677396faa6cd2168241136ddc790e1abcd57a13a0e86b9b1d91e815604d84"
    end
    on_intel do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.0/agyctl_v0.3.0_Linux_x86_64.tar.gz"
      sha256 "9ae4fa6bf54b55e0020f37d45c83410d431c437cb4e50f4d7e82289178c65366"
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
