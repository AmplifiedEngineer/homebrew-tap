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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.7/aetop-0.2.7-aarch64-apple-darwin.tar.gz"
      sha256 "93b3ffa897e84cb8050e9cbf75cce040881eba29f2124584199a174743aec00c"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.7/aetop-0.2.7-aarch64-apple-darwin.tar.gz"
      sha256 "93b3ffa897e84cb8050e9cbf75cce040881eba29f2124584199a174743aec00c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.7/aetop-0.2.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "453d8e9ad7c3cdae651957040ed85ec7c05a8593e59219dad533e12f9eed478a"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.7/aetop-0.2.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e9f48813b6c113259eeda2eaf8de09dc2bdc191c192a39f05206301ecd8da9f2"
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
