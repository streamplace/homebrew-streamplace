
class Streamplace < Formula
  desc "Live video for the AT Protocol. Solving video for everybody forever."
  homepage "https://stream.place"
  license "GPL-3.0-or-later"
  version "0.13.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.7/streamplace-v0.13.7-darwin-arm64.tar.gz"
      sha256 "ae7b3095aaad87011579e3454ef5f714a3921f6381801024b709a28d86648934"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.7/streamplace-v0.13.7-darwin-amd64.tar.gz"
      sha256 "d740e2d1a9baae194ce5226afdf684fd408666bbf6a63954f6b89871898be65c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.7/streamplace-v0.13.7-linux-arm64.tar.gz"
      sha256 "ebffde092120ebb581f19ccc6e5265d846eb6cf94b51a31ab9cec2587163753a"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.7/streamplace-v0.13.7-linux-amd64.tar.gz"
      sha256 "ea1fe0140684b2c4f3b05af0cf7322cf0ea447781f98f6f3301063d61e8d6c82"
    end
  end

  def install
    bin.install "streamplace" => "streamplace"
  end
end
