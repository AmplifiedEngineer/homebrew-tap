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
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.1/aetop-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "cc9d71835dafeab0bdf6ca758b2a333dd52d3d269232f9ac24d9e240f29f66e1"
    end

    on_intel do
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.1/aetop-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "cc9d71835dafeab0bdf6ca758b2a333dd52d3d269232f9ac24d9e240f29f66e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.1/aetop-0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4e841236e306d697569d75711897efb71c328204632ef8ff17dd3e7b018309ae"
    else
      url "https://github.com/amplifiedengineer/aetop/releases/download/v0.2.1/aetop-0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dae16c510545c565a2f595749bbe2d7ea217e748d8a807b6893336eaa3152577"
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
