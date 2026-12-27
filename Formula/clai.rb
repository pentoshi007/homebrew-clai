class Clai < Formula
  desc "Cross-platform terminal AI assistant with ask and agent modes"
  homepage "https://github.com/pentoshi007/clai"
  version "6.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-darwin-arm64"
      sha256 "eb683e0098ae347f8c280758f6b71a61a84a9ad0c29628829b3d093c8457dbe1"
    else
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-darwin-x64"
      sha256 "f68096e6b0b2035d619c6c99ab16429982719adf7ae1fd5d067d8db14694d127"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-linux-arm64"
      sha256 "bba29786ec397c0460025ab3d11205d35c6cb7f06b6c341d8e34f46908ff7f4e"
    else
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-linux-x64"
      sha256 "bc59dbc7c0c8f22583e8a7d816ff5b7c2fbf089ebf4163ff47a36ae7b89588d8"
    end
  end

  def install
    bin.install Dir["clai-*"].first => "clai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clai --version")
  end
end
