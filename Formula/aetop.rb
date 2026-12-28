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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.8/aetop-0.2.8-aarch64-apple-darwin.tar.gz"
      sha256 "bc5cc1cbe0780f6326a227e83a7d7454f1b26df4a576f43d91f070ad8364eeb3"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.8/aetop-0.2.8-aarch64-apple-darwin.tar.gz"
      sha256 "bc5cc1cbe0780f6326a227e83a7d7454f1b26df4a576f43d91f070ad8364eeb3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.8/aetop-0.2.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0b71756523d05a85e81fd8b14fa5d39897758b423445e3dd57949cccc68db240"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.8/aetop-0.2.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "45c144f7b7d9d00a0939e60b7aa6553dbf27f65f148ae8e344917f6b7b80ec64"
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
