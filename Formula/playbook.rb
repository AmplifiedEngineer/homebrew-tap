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
      url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.1/playbook-0.46.1-aarch64-apple-darwin"
      sha256 "bd87b6e990b540090f7580e7b499bfd1195bf735dda6317d3e1b07b959e220a4"
      resource "pbdoc" do
        url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.1/pbdoc-0.46.1-aarch64-apple-darwin.tar.gz"
        sha256 "320615a0cfe49d272e3867e0e5a0d2e55fbacf2f18eebda9c03028b79f27a6ae"
      end
    end

    on_intel do
      url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.1/playbook-0.46.1-aarch64-apple-darwin"
      sha256 "bd87b6e990b540090f7580e7b499bfd1195bf735dda6317d3e1b07b959e220a4"
      resource "pbdoc" do
        url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.1/pbdoc-0.46.1-aarch64-apple-darwin.tar.gz"
        sha256 "320615a0cfe49d272e3867e0e5a0d2e55fbacf2f18eebda9c03028b79f27a6ae"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.1/playbook-0.46.1-aarch64-unknown-linux-musl"
      sha256 "6f4487b1dcb94f2e55d22ef8fab3aa64447a321ce94bcdabee51fc7bb28a1fbb"
      resource "pbdoc" do
        url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.1/pbdoc-0.46.1-aarch64-unknown-linux-musl.tar.gz"
        sha256 "d01d67f29918ef917706ab7314642f30e5487e1926cd3fb8c3bbd52825e21209"
      end
    else
      url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.1/playbook-0.46.1-x86_64-unknown-linux-musl"
      sha256 "a5aca2b21324adfac909829921f3b7f1455d8a868cae8e2979c081e1a6e5a8c3"
      resource "pbdoc" do
        url "https://github.com/amplifiedengineer/playbook/releases/download/v0.46.1/pbdoc-0.46.1-x86_64-unknown-linux-musl.tar.gz"
        sha256 "a1b5aa6a0676d6403c7157482fb796f7d20aa1d37e830afac0395a577d8a5e9d"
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
