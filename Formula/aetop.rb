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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.3.0/aetop-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "2ea56b16534df59354eb2f3a7f9e4d176d711163d34fa84db828f2454c64146e"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.3.0/aetop-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "2ea56b16534df59354eb2f3a7f9e4d176d711163d34fa84db828f2454c64146e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.3.0/aetop-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dce994e6eb700d41ae348ed1d64ddcc038ce1fd0f81f82c6edf72c4a766b4e95"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.3.0/aetop-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d5b8fa621dba913c683c29cd29d7dbdf8dbc63245feb29f1c98441044ae98fe9"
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
