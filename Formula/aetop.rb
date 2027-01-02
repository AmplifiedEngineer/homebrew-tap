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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.5/aetop-0.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "9cd9ee89cc3e86695a5939598ce61f720f7c10f0bb540b23b2cb9e0545669447"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.5/aetop-0.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "9cd9ee89cc3e86695a5939598ce61f720f7c10f0bb540b23b2cb9e0545669447"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.5/aetop-0.5.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c41103c7fbb0de61ce5a34d8b5ff2fc791d6ac4e3b1eeef45aa89c1ce8341915"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.5.5/aetop-0.5.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "79e54fef800e6f604a499be179a5e530be298b9e0e3713609cde3de263b9e309"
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
