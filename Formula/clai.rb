class Clai < Formula
  desc "Cross-platform terminal AI assistant with ask and agent modes"
  homepage "https://github.com/pentoshi007/clai"
  version "6.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-darwin-arm64"
      sha256 "9e92f7ba9e8645f3b96c36ba7bd8f0df3c326c4b3c164bdf495fc47d976104ef"
    else
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-darwin-x64"
      sha256 "f943920216ec76a009afb7ad46a9ca70687316af7bc4811e27557903a6d6a07b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-linux-arm64"
      sha256 "57fecb8ef1b26570cc6c1ecc871e4b84585e780e2ca04f45eea2b94bb4f9040f"
    else
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-linux-x64"
      sha256 "d488b3e1c297a482d43e9345a0ae0851f715f3ef4905f94d120e686d92537f48"
    end
  end

  def install
    bin.install Dir["clai-*"].first => "clai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clai --version")
  end
end
