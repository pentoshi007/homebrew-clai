class Clai < Formula
  desc "Cross-platform terminal AI assistant with ask and agent modes"
  homepage "https://github.com/pentoshi007/clai"
  version "5.12.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-darwin-arm64"
      sha256 "89d00d8556eb3ecdb3e7e1f315f9876aa899b62aea921fd42ace6ff2b8d4a0c2"
    else
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-darwin-x64"
      sha256 "772a6868aaad95cbee09313bde5087b63e18c6da4bdcfa97df78a82089fb73f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-linux-arm64"
      sha256 "7ecbe87f6e12ace8ddef35333080e86ecf8fb45d8cf71c4dcc1fb33f87388b24"
    else
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-linux-x64"
      sha256 "b7dae42b4e1c67c4ac61c5821e2a328c8570d86af4531206762b149fb20e6dff"
    end
  end

  def install
    bin.install Dir["clai-*"].first => "clai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clai --version")
  end
end
