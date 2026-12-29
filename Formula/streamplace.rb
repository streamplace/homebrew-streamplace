
class Streamplace < Formula
  desc "Live video for the AT Protocol. Solving video for everybody forever."
  homepage "https://stream.place"
  license "GPL-3.0-or-later"
  version "0.13.13"

  on_macos do
    if Hardware::CPU.arm?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.13/streamplace-v0.13.13-darwin-arm64.tar.gz"
      sha256 "38013aaf92b830e7313693fafd12106a873c027e0fca4ec7b66984ea484cf74e"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.13/streamplace-v0.13.13-darwin-amd64.tar.gz"
      sha256 "fcc5449c9cfe54061f609b6c2d7796dd70d6cb3ba0537a5817ab849b2550cac2"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.13/streamplace-v0.13.13-linux-arm64.tar.gz"
      sha256 "b50e99b12d1ddf386f37a400d1fa8d99aae4d40558b42cf7e1f07cd405938f7b"
    end

    if Hardware::CPU.intel?
      url "https://git-cloudflare.stream.place/api/v4/projects/1/packages/generic/latest/v0.13.13/streamplace-v0.13.13-linux-amd64.tar.gz"
      sha256 "6b8002e846bdee29a25bf62e966d1b95a6089748ae504abc630fac9eee8f97e5"
    end
  end

  def install
    bin.install "streamplace" => "streamplace"
  end
end
