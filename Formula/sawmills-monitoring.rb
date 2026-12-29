class SawmillsMonitoring < Formula
  desc "CLI for Sawmills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.13.1"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.13.1/mills_mills-v0.13.1_Darwin_arm64.tar.gz"
      sha256 "ec6faa2d8816d492f74d5c7be76bce1c4b76269fa2edd0a2da69c335d2bcf384"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.13.1/mills_mills-v0.13.1_Darwin_x86_64.tar.gz"
      sha256 "8cf657118efd494c07b98e0adb27a618649e09cc390c3859947e94572d8f98c4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.13.1/mills_mills-v0.13.1_Linux_arm64.tar.gz"
      sha256 "37179b5411e6f193bbcb9efc3b477a501ceb92a3ae59f3374d0344701379d1f5"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.13.1/mills_mills-v0.13.1_Linux_x86_64.tar.gz"
      sha256 "7df29b6a1a9ced763ec4258d3b84b70fdfa3113670426ee954553c03fdfb27e0"
    end
  end

  def install
    bin.install "sawmills-monitoring"
    bin.install_symlink "sawmills-monitoring" => "mills"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sawmills-monitoring --version")
    assert_match version.to_s, shell_output("#{bin}/mills --version")
  end
end
