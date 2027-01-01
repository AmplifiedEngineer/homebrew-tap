class Aetop < Formula
  desc "AE Agent Budget Dashboard: Claude Code and Codex token use and cost"
  homepage "https://github.com/amplifiedengineer/aetop"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_releases
    regex(/^v(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.3/aetop-0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "3ee69a84e1a4dd42dad94641e2c4c542ea09e64fe93038942e155e4ed33d4326"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.3/aetop-0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "3ee69a84e1a4dd42dad94641e2c4c542ea09e64fe93038942e155e4ed33d4326"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.3/aetop-0.5.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "10dcbdafc5cca950e7679a3df774d3f77be05ac91d7031eb0e67a8ab99339fa1"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.3/aetop-0.5.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1de74be808943549cfac9507cc5fc9e7cf4ed4f55839be7fefd2780870c8e034"
    end
  end

  def install
    bin.install "aetop"
  end

  def caveats
    <<~EOS
      Run `aetop` to start.
      Release notes: https://github.com/amplifiedengineer/aetop/releases/tag/v#{version}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aetop --version")
  end
end
