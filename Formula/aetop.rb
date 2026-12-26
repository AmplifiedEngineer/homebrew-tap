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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.0/aetop-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "90f053185b8b6ea50cd0df9bb38660864f080e4bb80a39db196e0c954fc1442d"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.0/aetop-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "90f053185b8b6ea50cd0df9bb38660864f080e4bb80a39db196e0c954fc1442d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.0/aetop-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "de73cc906b81ac1b1502ab16ddb8222568f45aa148ea45e43f65a98894fca777"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.0/aetop-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3a5e36ab3769c715eaeb53536d907fccd2eaccc1bf91ac18d175de61a008c61c"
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
