class SawmillsMonitoring < Formula
  desc "CLI for Sawmills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.15.3"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.15.3/mills_mills-v0.15.3_Darwin_arm64.tar.gz"
      sha256 "3516324cf7b9df4191c7cb23d757d12cb88d3d46fffaadb43f4bea76b75c8818"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.15.3/mills_mills-v0.15.3_Darwin_x86_64.tar.gz"
      sha256 "dff8973295734ddc4a098335db41031b3c9633dff8a80703ea50da597327cb6e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.15.3/mills_mills-v0.15.3_Linux_arm64.tar.gz"
      sha256 "26c2c71f3bf65a29e979a649c779ee4e32d7d663b790263f6f7817619d624732"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.15.3/mills_mills-v0.15.3_Linux_x86_64.tar.gz"
      sha256 "421fbeeec30d686340cf2ccc0de7ee8033fa42d0d2cfe125de5c58a2531ac512"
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
