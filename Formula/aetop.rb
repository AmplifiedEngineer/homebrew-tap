class Aetop < Formula
  desc "Terminal dashboard of Claude Code and Codex token use and cost"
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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.1.0/aetop-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "5361beb6b71e571ea1b3be3720e82a01f56105a13bfb3ff4fbd155018c34d7e7"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.1.0/aetop-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "5361beb6b71e571ea1b3be3720e82a01f56105a13bfb3ff4fbd155018c34d7e7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.1.0/aetop-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8c13aeceda3f75a7689f932abf884651aefef383c3124b0ab3c5c0db54126502"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.1.0/aetop-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1d6925559535dda2ea3082339c62e603314f658c8b572487546778faf126f55b"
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
