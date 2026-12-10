class SawmillsMonitoring < Formula
  desc "CLI for Sawmills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.7.0"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.7.0/mills_mills-v0.7.0_Darwin_arm64.tar.gz"
      sha256 "57343f2bed0d6f65944f8ecc626eb1e8b2e7fb81e3479d6e25ce69aa17c4ee01"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.7.0/mills_mills-v0.7.0_Darwin_x86_64.tar.gz"
      sha256 "19f0307e69e2219c150019bffc448b2054fabee6bea62a777d53e3d8820f301d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.7.0/mills_mills-v0.7.0_Linux_arm64.tar.gz"
      sha256 "b3d7b6be8ee47bd5e12f071d774352e8912ff4f3d7fa65155675b3d11c1d89bd"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.7.0/mills_mills-v0.7.0_Linux_x86_64.tar.gz"
      sha256 "9304c608daf29c3f114bf58414a89cd1adb9705710111501d1cdabb7ad8845bb"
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
