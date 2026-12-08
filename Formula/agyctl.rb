class Agyctl < Formula
  desc "Manage multiple Google Antigravity accounts via unmodified agy CLI"
  homepage "https://github.com/Sawmills/agyctl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/agyctl/releases/download/v0.2.0/agyctl_v0.2.0_Darwin_arm64.tar.gz"
      sha256 "66d8b3f0b3f3b866a709da88a98d7ad8e5ec1228a252d3f1361d9376b780e9b4"
    else
      url "https://github.com/Sawmills/agyctl/releases/download/v0.2.0/agyctl_v0.2.0_Darwin_x86_64.tar.gz"
      sha256 "6c47aa746076c566fadb222d5ccdfc5a4ce60c90d725cdf66c861728bb034171"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.2.0/agyctl_v0.2.0_Linux_arm64.tar.gz"
      sha256 "9c38c89a29e2f09097f624f6912281facbb80dfd4d810ccac3fbc0e0dea1d7d5"
    end
    on_intel do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.2.0/agyctl_v0.2.0_Linux_x86_64.tar.gz"
      sha256 "ec7674529113ec50f7159d550f5ed3a4fdf2561f8d6662d4337903d0ccae629c"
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
