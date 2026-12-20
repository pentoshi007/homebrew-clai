class Clai < Formula
  desc "Cross-platform terminal AI assistant with ask and agent modes"
  homepage "https://github.com/pentoshi007/clai"
  version "5.16.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-darwin-arm64"
      sha256 "59d3fc570506f290694c2822f93efb8c0bfe449c36d0d8de67a7b0ce8315a38e"
    else
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-darwin-x64"
      sha256 "ec7f4d7c6c449b7182e711053bc7fe4264fbbd10fa969fd744437b16c765dc1d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-linux-arm64"
      sha256 "db8eea96ed1c276d69f2d8e2e3a2d1f7c655d723e7343401a77e92d838ad47bb"
    else
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-linux-x64"
      sha256 "6a68c1b4e77462f532f96558e1ac06087951173dee856d15a36f86c0dba05f75"
    end
  end

  def install
    bin.install Dir["clai-*"].first => "clai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clai --version")
  end
end
