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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.4.0/aetop-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "0b9d74d13744c436b503ab7e2f2cb45fb64f96221fa4ace6343b4d553b917153"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.4.0/aetop-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "0b9d74d13744c436b503ab7e2f2cb45fb64f96221fa4ace6343b4d553b917153"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.4.0/aetop-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "84c6704b465bbca7ca5ff82be8a479313e90b8a115f49be460d11b09c0a08f1e"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.4.0/aetop-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "41572ffb81de7e41344d899641a855b7f9006127d0c80a315eee9e750fbf9615"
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
