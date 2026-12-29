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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.3.1/aetop-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "75f70cde77d6a7727f217da3323ecfc55282ee36d82e4da7275dcdfece6cce42"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.3.1/aetop-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "75f70cde77d6a7727f217da3323ecfc55282ee36d82e4da7275dcdfece6cce42"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.3.1/aetop-0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "33813e715b2236fe13b095a765f29bc21423dd117f560f79e4b8f60969d46c05"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.3.1/aetop-0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6743c2674490709566772181e998b31cafd4fcf866e82f94376992724f406434"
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
