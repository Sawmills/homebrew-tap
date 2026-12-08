class Mills < Formula
  desc "CLI for Mills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.5.0"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.5.0/mills_mills-v0.5.0_Darwin_arm64.tar.gz"
      sha256 "a62fdeceb72e2a321443d5ac115f3f2b0cac551d6551f251d666edc4b6d87a62"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.5.0/mills_mills-v0.5.0_Darwin_x86_64.tar.gz"
      sha256 "5818f52dfaf570a9c886988bc332f474ce0b9cd45f836648793d5d47eaed8aa3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.5.0/mills_mills-v0.5.0_Linux_arm64.tar.gz"
      sha256 "ba5746a7fa91f05ce33d7b75f9a7ba6705cc984a3642c9bde932e6553d8df4f6"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.5.0/mills_mills-v0.5.0_Linux_x86_64.tar.gz"
      sha256 "946fd38a753e7fd76d680331299a7cd3478eb165f5e739e2522024b53558edcb"
    end
  end

  def install
    bin.install "mills"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mills --version")
  end
end
