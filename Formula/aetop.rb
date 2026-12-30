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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.2/aetop-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "72efa4e75a2ac8268c9eb9f4eba9c6a9fecbb748b069ab6ab885024fbf635505"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.2/aetop-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "72efa4e75a2ac8268c9eb9f4eba9c6a9fecbb748b069ab6ab885024fbf635505"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.2/aetop-0.5.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "37539123c375b2c38cd0a3319e46a62c926000e9ae358e4fe5f48fa1ae1b435a"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.2/aetop-0.5.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e00914faca84dcb2aba49aa5c5870a9b65ba4edfb9f6adbd410270f2af845d5e"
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
