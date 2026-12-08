
class Streamplace < Formula
  desc "Live video for the AT Protocol. Solving video for everybody forever."
  homepage "https://stream.place"
  license "GPL-3.0-or-later"
  version "0.13.8"

  on_macos do
    if Hardware::CPU.arm?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.8/streamplace-v0.13.8-darwin-arm64.tar.gz"
      sha256 "1a87da20403139ec5e4c8f4a6d24e73865800f975eac1f4e6ff2910c34d21a6f"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.8/streamplace-v0.13.8-darwin-amd64.tar.gz"
      sha256 "27cd5e49860a12f3fee7d602f3d1496ef2bc68e06897a7fd36d3854de885bbe8"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.8/streamplace-v0.13.8-linux-arm64.tar.gz"
      sha256 "6384f45538c86156b0f75f7d30f6257e07814e09f1d13cea3bf9c7b7dd4ba85f"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.8/streamplace-v0.13.8-linux-amd64.tar.gz"
      sha256 "76a132d45cb87130dbc5f8e62a990d14fe1c85dc1ef0b05afcfa369f910df628"
    end
  end

  def install
    bin.install "streamplace" => "streamplace"
  end
end
