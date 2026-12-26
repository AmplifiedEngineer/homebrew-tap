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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.4/aetop-0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "a7879c399c275ce52edb6b499d860e8e1562cf66b171b83fa001a98d5056cac8"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.4/aetop-0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "a7879c399c275ce52edb6b499d860e8e1562cf66b171b83fa001a98d5056cac8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.4/aetop-0.2.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e103823c6067317c653f45d035da96b6e9b59f61f40dafc7a399d664ceba6244"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.4/aetop-0.2.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b3d2ca8694bc949c89131d827d49f1b53848109e06c40f0e9683463ef1c22177"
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
