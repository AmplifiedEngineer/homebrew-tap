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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.1/aetop-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "e6a2e03a274f715c29ca6b908a838e5b923a461f5f3b23d53491bdc17ab14ef8"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.1/aetop-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "e6a2e03a274f715c29ca6b908a838e5b923a461f5f3b23d53491bdc17ab14ef8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.1/aetop-0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e1c943174f65b656fac2d027daa7fc4649cb6a3631ffde369dab29174a9ae94a"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.1/aetop-0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "82b67d62cf9c5780fa17824d3fbbef5f77834ca500e0908eeba283f4d7e22aa8"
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
