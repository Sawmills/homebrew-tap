class SawmillsMonitoring < Formula
  desc "CLI for Sawmills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.10.0"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.10.0/mills_mills-v0.10.0_Darwin_arm64.tar.gz"
      sha256 "42b74e0915f660534ddc1e4b6f98b11ce2022eed9dbf8baf7002fbc0dc44b2a8"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.10.0/mills_mills-v0.10.0_Darwin_x86_64.tar.gz"
      sha256 "1419476024168c584a65417c226e87f59b973a8ee7476140789744a95ea74220"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.10.0/mills_mills-v0.10.0_Linux_arm64.tar.gz"
      sha256 "5d9f8e1455c94b62375d3c9d56bf960e47df0163c667eb440b8dcb2bed041545"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.10.0/mills_mills-v0.10.0_Linux_x86_64.tar.gz"
      sha256 "0e191cc9434bff52a3ca5b56b57f866095ead0355fea1c87ac3b6590b543c0e5"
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
