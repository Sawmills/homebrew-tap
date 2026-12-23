class SawmillsMonitoring < Formula
  desc "CLI for Sawmills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.11.0"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.11.0/mills_mills-v0.11.0_Darwin_arm64.tar.gz"
      sha256 "df84bff3aee25c4e9f4535d5272a7dc6712e6c5443e6d5f573da2e516baa9d30"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.11.0/mills_mills-v0.11.0_Darwin_x86_64.tar.gz"
      sha256 "2cb53bd56d00e72db20154b233b31e307a91878c34a4f5e1cdd6e089065323fc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.11.0/mills_mills-v0.11.0_Linux_arm64.tar.gz"
      sha256 "38ae5542001fdddd2e2ae2d293d94abcb6584e2a74886cddb749814d5f2f77b2"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.11.0/mills_mills-v0.11.0_Linux_x86_64.tar.gz"
      sha256 "78549852d606c22eeaf80ced853751bb19839f75f9f9a18a287416a8b5c61266"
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
