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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.4/aetop-0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "246c9b21d47c3242539d6a74d85b6dcc268af687a4de77f11860d50083ee5fea"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.4/aetop-0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "246c9b21d47c3242539d6a74d85b6dcc268af687a4de77f11860d50083ee5fea"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.4/aetop-0.5.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c2b707e2cf264a804018331b3f9e78a266873c288632400536f1891fc17e9f86"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.4/aetop-0.5.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "481f22d3298c15a406ec978ac9e97dd6a39187f7834de5b25f84303f1620586a"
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
