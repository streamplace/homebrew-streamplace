
class Streamplace < Formula
  desc "Live video for the AT Protocol. Solving video for everybody forever."
  homepage "https://stream.place"
  license "GPL-3.0-or-later"
  version "0.13.12"

  on_macos do
    if Hardware::CPU.arm?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.12/streamplace-v0.13.12-darwin-arm64.tar.gz"
      sha256 "d037997dc2e913ccdefb2789f293693030624a36a0400255e0e2c73d1b80331e"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.12/streamplace-v0.13.12-darwin-amd64.tar.gz"
      sha256 "c908da8c695cd16acaf710ded122c1187809dfb9f3408e0e28b8504aed7f2b37"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.12/streamplace-v0.13.12-linux-arm64.tar.gz"
      sha256 "f03e47a74c5c4ed30c07c586006193a37e555fc1c32809c9d0228fe2cc67d13f"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.12/streamplace-v0.13.12-linux-amd64.tar.gz"
      sha256 "b6a4445517b5cd5912c9f248983329858640d7236107b22e3e7e61bb10eb32c7"
    end
  end

  def install
    bin.install "streamplace" => "streamplace"
  end
end
