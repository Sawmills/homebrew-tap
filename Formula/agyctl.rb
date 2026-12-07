class Agyctl < Formula
  desc "Manage multiple Google Antigravity accounts (CLI, App, IDE, and SDK)"
  homepage "https://github.com/Sawmills/agyctl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/agyctl/releases/download/v0.1.1/agyctl_v0.1.1_Darwin_arm64.tar.gz"
      sha256 "2f685c4dd8197e0d450c81715fc9d8db60562b394bcf22bd66ac08a467550c9c"
    else
      url "https://github.com/Sawmills/agyctl/releases/download/v0.1.1/agyctl_v0.1.1_Darwin_x86_64.tar.gz"
      sha256 "fb222ffba1efd962e8a33359a068bc9c3eaaf22840b239ea6cd5f8cf0974e6f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.1.1/agyctl_v0.1.1_Linux_arm64.tar.gz"
      sha256 "9929dfed32931505be6ee921005094dc9071a83df68e9b894281b56c97dc7159"
    end
    on_intel do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.1.1/agyctl_v0.1.1_Linux_x86_64.tar.gz"
      sha256 "5fbf6fca549379cd0051ce9db0c98554a1dde0f71066631e7e1e0d69babcd7cf"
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
