class SawmillsMonitoring < Formula
  desc "CLI for Sawmills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.9.0"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.9.0/mills_mills-v0.9.0_Darwin_arm64.tar.gz"
      sha256 "97c1abdcbdb9f03530cefb0d441e42083d18aa73696a86658a11bf6d54e14d8e"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.9.0/mills_mills-v0.9.0_Darwin_x86_64.tar.gz"
      sha256 "634d3303b40bbf39b82a06e11e1bf56c7ccd51ae99ee017eb8f879864dbff080"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.9.0/mills_mills-v0.9.0_Linux_arm64.tar.gz"
      sha256 "d5aa368eb5e3ba946622827954132114b102915689a374c71305b36b6da49ec8"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.9.0/mills_mills-v0.9.0_Linux_x86_64.tar.gz"
      sha256 "4f26140425204190dfebfb3b5890fa7699d231e0aad8dcfc4c16af29e62d7ece"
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
