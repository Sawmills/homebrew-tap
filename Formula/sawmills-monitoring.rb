class SawmillsMonitoring < Formula
  desc "CLI for Sawmills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.15.0"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.15.0/mills_mills-v0.15.0_Darwin_arm64.tar.gz"
      sha256 "1b21e651835a501ed4b7d57ae92578b7b6b7d11aaba3458e5c057bda8b5ce7bf"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.15.0/mills_mills-v0.15.0_Darwin_x86_64.tar.gz"
      sha256 "65ae3e78218ca9f1a0b59a11d0c2de31b92d87daa5e398e6be83420fa2daf1d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.15.0/mills_mills-v0.15.0_Linux_arm64.tar.gz"
      sha256 "9698ff762c4e812adada7e30da1bebc38d504d1472b3b9fc99148ecd7c8a059e"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.15.0/mills_mills-v0.15.0_Linux_x86_64.tar.gz"
      sha256 "52be6ed9037dee9097cc10f4f79e4559fa912f919a7a8c9790bea96ff39a3066"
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
