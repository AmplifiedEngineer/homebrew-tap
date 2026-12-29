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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.3.2/aetop-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "f39a5ea2a1472c9e4468297158c3dbd3176fac26ef31591790fd5ad296b4bded"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.3.2/aetop-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "f39a5ea2a1472c9e4468297158c3dbd3176fac26ef31591790fd5ad296b4bded"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.3.2/aetop-0.3.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4d5f0778d8396756ebc8f554f4bf458116b34fb3274052bc16f0fc0c3922f629"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.3.2/aetop-0.3.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c25dc01ba8cb20aa44ac7ce367052b0d4c6649287939325a84df86026cae2bbf"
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
