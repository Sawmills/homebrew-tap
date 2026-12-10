class Agyctl < Formula
  desc "Manage multiple Google Antigravity accounts via unmodified agy CLI"
  homepage "https://github.com/Sawmills/agyctl"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.1/agyctl_v0.3.1_Darwin_arm64.tar.gz"
      sha256 "dc4c6c060caab792492278c7e7f2c4511969f96cd469daca889bed764c0d8d2a"
    else
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.1/agyctl_v0.3.1_Darwin_x86_64.tar.gz"
      sha256 "a92199c219aa8a1f290e4f7c6a0bdb68b4026ef2fea25d5b049bfc9763cab01b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.1/agyctl_v0.3.1_Linux_arm64.tar.gz"
      sha256 "94cec5fe42b06de42df0262edfe90aee861f94a3713c34f76a3e871f1f8a7454"
    end
    on_intel do
      url "https://github.com/Sawmills/agyctl/releases/download/v0.3.1/agyctl_v0.3.1_Linux_x86_64.tar.gz"
      sha256 "50acfea6b995ffb8d47e193d007de2f7ed424e3e6867677510914ba917521846"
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
