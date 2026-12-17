class Agyctl < Formula
  desc "Manage multiple Google Antigravity accounts via unmodified agy CLI"
  homepage "https://github.com/Sawmills/agyctl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.2/agyctl_v0.3.2_Darwin_arm64.tar.gz"
      sha256 "5d6adf313488d0cfe53055fcff965f2de95570ff1175c0cf2dca66734f3c5891"
    else
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.2/agyctl_v0.3.2_Darwin_x86_64.tar.gz"
      sha256 "21fe1a3ca922cab6cb8540b28bb4c3253250d1ae814a061fd27349b5ff77904c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.2/agyctl_v0.3.2_Linux_arm64.tar.gz"
      sha256 "304110222617878d8348a8a7c13746394c6e5c16ae56edee62814654c2157bc8"
    end
    on_intel do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.2/agyctl_v0.3.2_Linux_x86_64.tar.gz"
      sha256 "8a8850728635f46519bccbe719985c3ae163a9cdecb3bc00a7447d3949dd75b7"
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
