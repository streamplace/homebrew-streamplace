
class Streamplace < Formula
  desc "Live video for the AT Protocol. Solving video for everybody forever."
  homepage "https://stream.place"
  license "GPL-3.0-or-later"
  version "0.13.6"

  on_macos do
    if Hardware::CPU.arm?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.6/streamplace-v0.13.6-darwin-arm64.tar.gz"
      sha256 "2e87590c03c6ac4f0e849659888e7b494b75824ad8098f9dc0b941d19409b08c"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.6/streamplace-v0.13.6-darwin-amd64.tar.gz"
      sha256 "7cdd28e2b65ede2f7042c79759df67d1bf2764de96b2588bdd49bf156c81adb9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.6/streamplace-v0.13.6-linux-arm64.tar.gz"
      sha256 "8a53ca4541821f9a15e527395c3cd0c281bbf727d04f5aac2d1490115a41e5df"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.6/streamplace-v0.13.6-linux-amd64.tar.gz"
      sha256 "70714fb38e20acb2117ab59b72d52731e0225ba1c82f6ad688551567c20a39e0"
    end
  end

  def install
    bin.install "streamplace" => "streamplace"
  end
end
