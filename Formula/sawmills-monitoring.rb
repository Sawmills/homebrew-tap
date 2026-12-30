class SawmillsMonitoring < Formula
  desc "CLI for Sawmills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.15.1"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.15.1/mills_mills-v0.15.1_Darwin_arm64.tar.gz"
      sha256 "9a11b841f481b9a0ffc6060d8f20ac4c4fc31af5994ed848b586889a3cbecadc"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.15.1/mills_mills-v0.15.1_Darwin_x86_64.tar.gz"
      sha256 "a257dabbdfe17529cc751e01f3ceb088ddbc4376a66797f4b084ac7fbbb71a8d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.15.1/mills_mills-v0.15.1_Linux_arm64.tar.gz"
      sha256 "0328aeac392f7e5a10d6eda7b45ce895218c366a2e110b3136250541376cf0b7"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.15.1/mills_mills-v0.15.1_Linux_x86_64.tar.gz"
      sha256 "dd0ee45e87cb86812e9ba4f2983b45186e7bda476b6adf9051e28cab30ae381c"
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
