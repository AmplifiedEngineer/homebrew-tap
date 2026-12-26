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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.2/aetop-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "73a587899326f432be70b02a3d324fb784472cf41ca6528cd6a509db1ab2a76b"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.2/aetop-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "73a587899326f432be70b02a3d324fb784472cf41ca6528cd6a509db1ab2a76b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.2/aetop-0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9ddfd9ad25291a2b0983fcfd7ba5cd55667b00a7d80325c28294a0c4eaba47f8"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.2/aetop-0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2ae47d765e8b654233baa789a78a51570e5d5ab1ed3d272312df9982560a912a"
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
