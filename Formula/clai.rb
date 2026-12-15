class Clai < Formula
  desc "Cross-platform terminal AI assistant with ask and agent modes"
  homepage "https://github.com/pentoshi007/clai"
  version "5.15.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-darwin-arm64"
      sha256 "f0911f89130b2890f06ac9bcb4bc37beca65d8f5641e544bba21c3f0c42f3f4b"
    else
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-darwin-x64"
      sha256 "4b3cabf2ebfd39fb8d0204e017a34146cde66f5823ec0f84f2f9374ad88d0bda"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-linux-arm64"
      sha256 "341b987d86fded26474b067e8dbf3b6a990afe7eab9db77e3bacebdbeab6fd04"
    else
      url "https://downloads.clai.aniketpandey.website/v#{version}/clai-bun-linux-x64"
      sha256 "782d79177c1a610e7eb57b92762a5243b3126b24e891e57f36314c953f6319ce"
    end
  end

  def install
    bin.install Dir["clai-*"].first => "clai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clai --version")
  end
end
