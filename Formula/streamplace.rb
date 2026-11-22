
class Streamplace < Formula
  desc "Live video for the AT Protocol. Solving video for everybody forever."
  homepage "https://stream.place"
  license "GPL-3.0-or-later"
  version "0.13.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.5/streamplace-v0.13.5-darwin-arm64.tar.gz"
      sha256 "bbed16def768965024ccd8de1810d060db2c15a92a746ec3991530b436233bc3"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.5/streamplace-v0.13.5-darwin-amd64.tar.gz"
      sha256 "ff5557795435f281809f8777bb8efe15c3925c9cb71c5fd9cc4f9db750d536b2"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.5/streamplace-v0.13.5-linux-arm64.tar.gz"
      sha256 "e1ee682bb98d6016926e55a7105fff685a9dd4db3dff38281eabadb68d25be5e"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.5/streamplace-v0.13.5-linux-amd64.tar.gz"
      sha256 "c27a7c0680b78ab6b11a45d3a4bd2bfb3d4a0b864f57b0536549c74f177ef30f"
    end
  end

  def install
    bin.install "streamplace" => "streamplace"
  end
end
