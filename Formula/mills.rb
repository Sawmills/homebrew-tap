class Mills < Formula
  desc "CLI for Mills Issues, Cases, Monitors and Knowledge, built for agents"
  homepage "https://github.com/Sawmills/sawmills-cli"
  version "0.5.1"
  # Homebrew formula distributes Sawmills binaries under proprietary terms.
  # Source repository metadata in Cargo.toml remains MIT.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.5.1/mills_mills-v0.5.1_Darwin_arm64.tar.gz"
      sha256 "6e70438edb759a87223a0585c8d9a5d43c9e26dc427d1da03164cf271648feba"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.5.1/mills_mills-v0.5.1_Darwin_x86_64.tar.gz"
      sha256 "75dbfdb62efe519d4c03afe781d976f9e540aa0d3037dbfb7586cf7c70be5abf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.5.1/mills_mills-v0.5.1_Linux_arm64.tar.gz"
      sha256 "4fbbe807e13986a39c0f1181c64b8d826909076136999b25ea1b651f35157bb6"
    else
      url "https://sawmills-plat-ue1-staging-public-artifacts.s3.us-east-1.amazonaws.com/releases/mills-v0.5.1/mills_mills-v0.5.1_Linux_x86_64.tar.gz"
      sha256 "b0b3ffe58250d91c5c54a6df55b35a7c349fa3d1977a3ec1555b2fcad91dbe09"
    end
  end

  def install
    bin.install "mills"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mills --version")
  end
end
