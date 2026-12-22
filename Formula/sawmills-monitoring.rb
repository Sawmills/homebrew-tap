class SawmillsMonitoring < Formula
  desc "CLI for Sawmills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.10.1"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.10.1/mills_mills-v0.10.1_Darwin_arm64.tar.gz"
      sha256 "6e7f35fc233fc08b28769d559a3f371d3c0c0c603937c9c9a5c544842466627d"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.10.1/mills_mills-v0.10.1_Darwin_x86_64.tar.gz"
      sha256 "f7afacadae0b79f444c976082eb326bd2c054c2d8be0a299d3e58b71b0b4d286"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.10.1/mills_mills-v0.10.1_Linux_arm64.tar.gz"
      sha256 "890cb0790aea2a05849a3d8a4ee2954e4138705c611a674e64bcc30b627562f6"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.10.1/mills_mills-v0.10.1_Linux_x86_64.tar.gz"
      sha256 "c57248fc63abab176245759baf25d197d4f49fb606019b250acb24f2792def0e"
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
