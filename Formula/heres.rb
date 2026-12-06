class Heres < Formula
  desc "Lightweight Git client"
  homepage "https://github.com/trenchrun/heres"
  url "https://github.com/trenchrun/heres/releases/download/v0.1.0/heres-0.1.0-arm64.tar.gz"
  sha256 "a7341adf5be239ce4b6a6845df9a8147f834929b5000927bf3fde19db3423deb"
  license "MIT"
  head "https://github.com/trenchrun/heres.git", branch: "main"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    if build.head?
      swift = Utils.safe_popen_read("swift", "--version")[/Swift version (\d+)/, 1].to_i
      if swift < 6
        odie <<~EOS
          Building Heres from source needs Swift 6: Command Line Tools 16 or later, or Xcode 16 or later.
          `softwareupdate --list` lists the Command Line Tools updates.
        EOS
      end
      system "scripts/build.sh", "release", "--disable-sandbox"
      prefix.install "build/Heres.app"
    else
      prefix.install "Heres.app"
    end
    bin.install_symlink prefix/"Heres.app/Contents/Helpers/heres"
  end

  def caveats
    <<~EOS
      Open a repository from a terminal with `heres [path]`.

      The app is at:
        #{opt_prefix}/Heres.app
      Spotlight and Launchpad don't list it, as they don't index Homebrew's folder; `heres` opens it.

      Add the Claude Code plugin with:
        claude plugin install heres --marketplace trenchrun/heres
      It updates with `brew upgrade`.

      Heres is signed ad hoc and not notarized; installed by Homebrew, it opens normally.
    EOS
  end

  test do
    assert_match "Usage: heres", shell_output("#{bin}/heres --no-such-option 2>&1", 2)
    plugin = shell_output("#{bin}/heres plugin path").strip
    assert_path_exists "#{plugin}/.claude-plugin/plugin.json"
    system "codesign", "--verify", "--deep", "--strict", prefix/"Heres.app"
  end
end
