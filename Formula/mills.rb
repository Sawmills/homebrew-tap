class Mills < Formula
  desc "CLI for Mills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.4.0"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.4.0/mills_mills-v0.4.0_Darwin_arm64.tar.gz"
      sha256 "0fa0f920da1b9d79b8a6c5a19233dfb58709b8e59787d3deb0a22819327fca86"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.4.0/mills_mills-v0.4.0_Darwin_x86_64.tar.gz"
      sha256 "2bfd89da8f38db53093ebce46503dd9b6d85d057cd1bd58cf6ed8d30038692d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.4.0/mills_mills-v0.4.0_Linux_arm64.tar.gz"
      sha256 "0a108580f694c7790a6328c761c3e4362199b006272dbf4b272e0affd19e14fa"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.4.0/mills_mills-v0.4.0_Linux_x86_64.tar.gz"
      sha256 "880b96ae6143feefb5a9dbc912d7abf62f4636e56eb878d103b266a02ec243a2"
    end
  end

  def install
    bin.install "mills"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mills --version")
  end
end
