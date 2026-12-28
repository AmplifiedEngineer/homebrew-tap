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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.6/aetop-0.2.6-aarch64-apple-darwin.tar.gz"
      sha256 "d7fed0b67a7b87476966327e557b48ee4a35fb740633703c9ab1d8b8995ad3cf"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.6/aetop-0.2.6-aarch64-apple-darwin.tar.gz"
      sha256 "d7fed0b67a7b87476966327e557b48ee4a35fb740633703c9ab1d8b8995ad3cf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.6/aetop-0.2.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2a083ba1f3a8de657412e7de6b894a8e3d4b3f23617712a46f574b1f3e73ba98"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.6/aetop-0.2.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "96f79bd94105ca2c7f6761462fa059aedce58758dd4833eab990dc4f69ec4c16"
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
