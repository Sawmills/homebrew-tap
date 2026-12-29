class SawmillsMonitoring < Formula
  desc "CLI for Sawmills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.13.0"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.13.0/mills_mills-v0.13.0_Darwin_arm64.tar.gz"
      sha256 "de8b8a6809d3a8ef04eb708c08bdc71ff2470dec292f4ea335bc3f7fcca46069"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.13.0/mills_mills-v0.13.0_Darwin_x86_64.tar.gz"
      sha256 "9619196697acfcdef1b01b1c8af165ad38c2d012191b6673c755ed089c3779d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.13.0/mills_mills-v0.13.0_Linux_arm64.tar.gz"
      sha256 "eda9ddfb8aea76ed0f63914588046a45a80a069fdabcfef7ec78ef937715a622"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.13.0/mills_mills-v0.13.0_Linux_x86_64.tar.gz"
      sha256 "6fe1c560682dfbea29120bd716d7b6968d8f5a21500be15e95845716d8ded0d3"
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
