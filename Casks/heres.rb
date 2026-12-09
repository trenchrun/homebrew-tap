cask "heres" do
  version "0.3.1"
  sha256 "8c42149b2bc3ed954d87cb03d81c8dbe6b01e237c8790ba97aa41728e2f418cb"

  url "https://github.com/trenchrun/heres/releases/download/v#{version}/heres-#{version}-arm64.dmg"
  name "Heres"
  desc "Git client for working beside AI coding agents"
  homepage "https://github.com/trenchrun/heres"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Heres.app"
  binary "#{appdir}/Heres.app/Contents/Helpers/heres"

  zap trash: [
    "~/Library/Application Support/io.github.trenchrun.heres",
    "~/Library/Caches/io.github.trenchrun.heres",
    "~/Library/Preferences/io.github.trenchrun.heres.plist",
    "~/Library/WebKit/io.github.trenchrun.heres",
  ]

  caveats <<~EOS
    Open a repository from a terminal with `heres [path]`.

    Add the Claude Code plugin with:
      claude plugin install heres --marketplace trenchrun/heres
    It updates with `brew upgrade`.
  EOS
end
