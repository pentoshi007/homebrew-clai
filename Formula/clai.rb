class Clai < Formula
  desc "Cross-platform terminal AI assistant with ask and agent modes"
  homepage "https://github.com/pentoshi007/clai"
  version "5.15.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-darwin-arm64"
      sha256 "ed2c06b09ffbbc8e37b6459441cb2e19cefd5e2acf7a9de01578613147fca2a1"
    else
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-darwin-x64"
      sha256 "55e97137573c1c4ebc49b9c689fb2e49a7d0813e1de2b1f7343d2c2ece4295f8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-linux-arm64"
      sha256 "4e4e99a0cff82629ea9ffdb61de6ab123b4e02e29a88b3c960514697875d7da9"
    else
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-linux-x64"
      sha256 "d35e8f9bc9d884a4a1e9a2f893b222de5821b148eb7835625ac60508607669f3"
    end
  end

  def install
    bin.install Dir["clai-*"].first => "clai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clai --version")
  end
end
