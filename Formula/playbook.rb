class Playbook < Formula
  desc "Claude Code plugin toolkit: hooks, launcher, and installer in one binary"
  homepage "https://github.com/amplifiedengineer/playbook"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_releases
    regex(/^v(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.0/playbook-0.46.0-aarch64-apple-darwin"
      sha256 "b409eba8356bb4a3fd25130984db52c47c4c90f85a007dcaaecb910738e4095a"
      resource "pbdoc" do
        url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.0/pbdoc-0.46.0-aarch64-apple-darwin.tar.gz"
        sha256 "68800b333a46519efe822d0ec0095d4d2b082d56faafb32c072fe324aa44c7c2"
      end
    end

    on_intel do
      url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.0/playbook-0.46.0-aarch64-apple-darwin"
      sha256 "b409eba8356bb4a3fd25130984db52c47c4c90f85a007dcaaecb910738e4095a"
      resource "pbdoc" do
        url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.0/pbdoc-0.46.0-aarch64-apple-darwin.tar.gz"
        sha256 "68800b333a46519efe822d0ec0095d4d2b082d56faafb32c072fe324aa44c7c2"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.0/playbook-0.46.0-aarch64-unknown-linux-musl"
      sha256 "1a1ae421233327d1e05247cf4af028059fc3808eaf4eb8da1c388f3fcaa52be4"
      resource "pbdoc" do
        url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.0/pbdoc-0.46.0-aarch64-unknown-linux-musl.tar.gz"
        sha256 "345c76a2630575d9e3c61a0efd82c1720ee398b5b2f986d7a0aa291119353027"
      end
    else
      url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.0/playbook-0.46.0-x86_64-unknown-linux-musl"
      sha256 "63858f13329342161bc7a56bcfd306a06318563cebc051711ee3a820f4485397"
      resource "pbdoc" do
        url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.0/pbdoc-0.46.0-x86_64-unknown-linux-musl.tar.gz"
        sha256 "93a633a3d1b17c0b9f0cd1f3595a96c6307b055770766b2fab6b84245bce2a94"
      end
    end
  end

  def install
    bin.install Dir["playbook-*"].first => "playbook"
    bin.install_symlink "playbook" => "pb"
    resource("pbdoc").stage do
      bin.install "pbdoc"
      doc.install "NOTICE-pbdoc"
    end
  end

  def caveats
    <<~EOS
      This formula installs the `playbook` command. `pb` is a short alias for
      `playbook`.
      It also installs the helper `pbdoc`, which `playbook` calls for you.
      Run `playbook setup` once (`playbook init` on 0.34 and earlier). In a
      terminal it asks before it adds the safety hooks to ~/.claude/settings.json,
      and it puts playbook on PATH for every shell, including the ones Claude
      Code starts for hooks.
      The plugin is `playbook@amplifiedengineer`, from the marketplace `amplifiedengineer/marketplace`.
      If you used the old playbook-hooks plugin, run
      `claude plugin uninstall playbook-hooks@pragmatic-engineer` first.
      Start sessions with `playbook cc` or `playbook ccd`. `pb cc` and `pb ccd`
      work too.
      Installing never edits your Claude Code settings. Upgrade with `brew upgrade playbook`.
      Release notes: https://github.com/amplifiedengineer/playbook/releases/tag/v#{version}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/playbook --version")
    assert_match version.to_s, shell_output("#{bin}/pb --version")
    assert_match version.to_s, shell_output("#{bin}/pbdoc --version")
  end
end
