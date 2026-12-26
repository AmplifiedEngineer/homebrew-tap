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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.3/aetop-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "7bfb39b244630104cc10c8757fc46723cf65688411333416a80eedff3ad428f2"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.3/aetop-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "7bfb39b244630104cc10c8757fc46723cf65688411333416a80eedff3ad428f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.3/aetop-0.2.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6cc7f705628629958091c049dba428a2892841ec170302167ef6ebc3924ce459"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.3/aetop-0.2.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3b817536ed2b81da4fc2e75e1a6e3cebb350209adc229021c8e9e343ce507249"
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
