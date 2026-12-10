
class Streamplace < Formula
  desc "Live video for the AT Protocol. Solving video for everybody forever."
  homepage "https://stream.place"
  license "GPL-3.0-or-later"
  version "0.13.10"

  on_macos do
    if Hardware::CPU.arm?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.10/streamplace-v0.13.10-darwin-arm64.tar.gz"
      sha256 "ab299d17d351cf92574a0a11fd2e084e8548bce3fdf75294e8d92b4bffe1c997"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.10/streamplace-v0.13.10-darwin-amd64.tar.gz"
      sha256 "74b3d56bd892c03ea5b866210497f1f541b5adc2fc6adc3cac35752def19d7d8"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.10/streamplace-v0.13.10-linux-arm64.tar.gz"
      sha256 "551e0982d90177fb321d22cbb9b2ee2cda5bed1107f9b492d783ab0308aec5e2"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.10/streamplace-v0.13.10-linux-amd64.tar.gz"
      sha256 "0e75f0563238786a80e1a0e793fac39d4ae83ee00a06c337816f9fda7786c161"
    end
  end

  def install
    bin.install "streamplace" => "streamplace"
  end
end
