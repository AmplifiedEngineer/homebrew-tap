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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.0/aetop-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "562de3841e6091641378fb5860b2b4d0b19144513ceb0822060c3084cbc27cea"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.0/aetop-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "562de3841e6091641378fb5860b2b4d0b19144513ceb0822060c3084cbc27cea"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.0/aetop-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4a770e8bb17764af7303cdb91fd8cae4dc54be2123aee5973408ee7d7fc38dc6"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.0/aetop-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ad5c6f880435b3d4b572e13be9121bc2889bfc720f3216fdc736515cbd3a0b57"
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
