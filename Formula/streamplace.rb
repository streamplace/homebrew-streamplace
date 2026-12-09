
class Streamplace < Formula
  desc "Live video for the AT Protocol. Solving video for everybody forever."
  homepage "https://stream.place"
  license "GPL-3.0-or-later"
  version "0.13.9"

  on_macos do
    if Hardware::CPU.arm?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.9/streamplace-v0.13.9-darwin-arm64.tar.gz"
      sha256 "47ceb04ce3626a76256176745923306f3635502b9d2506ad9cc9643da0129115"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.9/streamplace-v0.13.9-darwin-amd64.tar.gz"
      sha256 "4ed5c26c8603a4efb3e628daaf5b9bbcd116adf5ebe764f2e9daa0b6f3f1f480"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.9/streamplace-v0.13.9-linux-arm64.tar.gz"
      sha256 "b84027741c1029c554c61b0007c1f975fe35d94a071671f5f28d94fcc3b3faec"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.9/streamplace-v0.13.9-linux-amd64.tar.gz"
      sha256 "fe3604efaa43e639e2fc6e67bd40d0b7ec51ce4d4656f77fff7a12908d03720c"
    end
  end

  def install
    bin.install "streamplace" => "streamplace"
  end
end
