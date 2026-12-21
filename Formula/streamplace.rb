
class Streamplace < Formula
  desc "Live video for the AT Protocol. Solving video for everybody forever."
  homepage "https://stream.place"
  license "GPL-3.0-or-later"
  version "0.13.11"

  on_macos do
    if Hardware::CPU.arm?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.11/streamplace-v0.13.11-darwin-arm64.tar.gz"
      sha256 "b4d39c81c7afd5741d4fc6afbc7edcbd545622327efb98c616920ab24e9f9c75"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.11/streamplace-v0.13.11-darwin-amd64.tar.gz"
      sha256 "221acb98b05ebf19253251e4ed48e78558435dbcea7ea25db97a9520b1ff829d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.11/streamplace-v0.13.11-linux-arm64.tar.gz"
      sha256 "5826ae854459c3a31cddc8aeaf9f3b6c4e84ac091be82622a856c97276a26b24"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.11/streamplace-v0.13.11-linux-amd64.tar.gz"
      sha256 "3616a25a597030fbea5ffde0122a3c4fb234bcf628112d8281dfe53d3efe5f97"
    end
  end

  def install
    bin.install "streamplace" => "streamplace"
  end
end
