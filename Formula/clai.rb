class Clai < Formula
  desc "Cross-platform terminal AI assistant with ask and agent modes"
  homepage "https://github.com/pentoshi007/clai"
  version "5.19.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-darwin-arm64"
      sha256 "c8a1c62b04109864024537c88a81318b3d8d591e6be44c19e56dbe716e9673b4"
    else
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-darwin-x64"
      sha256 "ad71eed9451623d9a30f43d6771895258fcc4f233741ea22e9f7e6c4852d7c90"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-linux-arm64"
      sha256 "bf632cd9b047a5a9e0bfef1b1c41fee3d2d740b305f4ea966cdf0b0eddfa9e27"
    else
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-linux-x64"
      sha256 "14e13fa4f5c5ac239ffdcf8cefdf0d8ef79c98449d0864018e53222beff4cc67"
    end
  end

  def install
    bin.install Dir["clai-*"].first => "clai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clai --version")
  end
end
