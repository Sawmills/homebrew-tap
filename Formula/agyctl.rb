class Agyctl < Formula
  desc "Manage multiple Google Antigravity accounts via unmodified agy CLI"
  homepage "https://github.com/Sawmills/agyctl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/agyctl/releases/download/v0.2.1/agyctl_v0.2.1_Darwin_arm64.tar.gz"
      sha256 "3084723b6955445edd409402e761aa5c0506e28cfd55c20297f580f8e510252e"
    else
      url "https://github.com/Sawmills/agyctl/releases/download/v0.2.1/agyctl_v0.2.1_Darwin_x86_64.tar.gz"
      sha256 "28b89f6a32733e5c7c911db1bdfa55f7cf28560afe278ebd64733144d66b09a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.2.1/agyctl_v0.2.1_Linux_arm64.tar.gz"
      sha256 "c15eed07ff7274c50bbac4048d5f758c78a767bc6ffd030a9318cf2d4737d4f0"
    end
    on_intel do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.2.1/agyctl_v0.2.1_Linux_x86_64.tar.gz"
      sha256 "732731337223a957fbd6e739fc981c4a07f81845ba28a10081ed022e38af313c"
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
