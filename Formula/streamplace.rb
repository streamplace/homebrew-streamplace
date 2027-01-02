
class Streamplace < Formula
  desc "Live video for the AT Protocol. Solving video for everybody forever."
  homepage "https://stream.place"
  license "GPL-3.0-or-later"
  version "0.13.14"

  on_macos do
    if Hardware::CPU.arm?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.14/streamplace-v0.13.14-darwin-arm64.tar.gz"
      sha256 "ea0bda363ff4bee246b3778e97dfcd5d628a9974e885dae2fde2b968dfdd0934"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.14/streamplace-v0.13.14-darwin-amd64.tar.gz"
      sha256 "aa5dde2d411a44c71442624f5de3a0832d5e97127fb636d9f517e905292e483a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.14/streamplace-v0.13.14-linux-arm64.tar.gz"
      sha256 "0742a1fc27421e6f1d765c6b276b3bed1377f292a71337d393937d8fd6574e97"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.14/streamplace-v0.13.14-linux-amd64.tar.gz"
      sha256 "af88a0c8fa2bcb71e9605ebf8bfc00041bc84ad9e3509f5b5295de35b48d2d72"
    end
  end

  def install
    bin.install "streamplace" => "streamplace"
  end
end
