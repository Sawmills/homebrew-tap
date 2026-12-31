class SawmillsMonitoring < Formula
  desc "CLI for Sawmills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.16.0"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.16.0/mills_mills-v0.16.0_Darwin_arm64.tar.gz"
      sha256 "9ba46ad837ee094a4aa2d022f0983c8eaf14bcb922e501ea56ebae92b8c07e12"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.16.0/mills_mills-v0.16.0_Darwin_x86_64.tar.gz"
      sha256 "6eb1984f2f3fd6cef123fae71d92f37a34cbec8cbc50626251e30816c93af492"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.16.0/mills_mills-v0.16.0_Linux_arm64.tar.gz"
      sha256 "89f6d48ea4bcf555bbd1b594df16d1df24b8361b7c389e26ff0da018a029e63c"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.16.0/mills_mills-v0.16.0_Linux_x86_64.tar.gz"
      sha256 "59ef6b902ae231bfb12e1748fe5d6cff8cd6718675da713b198b415590f643c7"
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
