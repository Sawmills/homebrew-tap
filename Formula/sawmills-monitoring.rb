class SawmillsMonitoring < Formula
  desc "CLI for Sawmills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.6.0"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.6.0/mills_mills-v0.6.0_Darwin_arm64.tar.gz"
      sha256 "c69a044636606f33d742ee56bedcb4125c2294251467c793c0b7f7ffaeb709f0"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.6.0/mills_mills-v0.6.0_Darwin_x86_64.tar.gz"
      sha256 "6efb685daa3afaba14c2b39d2a540e1ddc6e0f4b0da8223ad6d599d766ce45e7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.6.0/mills_mills-v0.6.0_Linux_arm64.tar.gz"
      sha256 "137114cee629552126a6444bfc62c23ed056fa423b14c4f2115b103718eff3fd"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.6.0/mills_mills-v0.6.0_Linux_x86_64.tar.gz"
      sha256 "774e6c46d3bcfb39bfaf8b1f4c6239bb89216797f133ae04a1a28c9e4f8c065a"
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
