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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.5/aetop-0.2.5-aarch64-apple-darwin.tar.gz"
      sha256 "d81c211a08554dfaa0635fe8adf8955a956d152c898bf39250a1e552db580c30"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.5/aetop-0.2.5-aarch64-apple-darwin.tar.gz"
      sha256 "d81c211a08554dfaa0635fe8adf8955a956d152c898bf39250a1e552db580c30"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.5/aetop-0.2.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "50b667513b756ceab00d54ca5d431f8c0e1700d282cbbeb6884539b7801fe6c3"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.5/aetop-0.2.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "31012dddcc1e9192c3b012c461ecfbfada0d866047c65b87f497ca998fd5d0f3"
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
