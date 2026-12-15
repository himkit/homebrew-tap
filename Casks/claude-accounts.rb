cask "claude-accounts" do
  version "1.4.1"
  sha256 "47f424f81cadd8e976a00fe0cc9cf7724a121a5b16006f38f22981899c500f1f"

  url "https://github.com/himkit/claude-accounts/releases/download/v#{version}/Claude-Accounts-v#{version}.zip"
  name "Claude Accounts"
  desc "Menu bar app that switches the Claude desktop app between accounts"
  homepage "https://github.com/himkit/claude-accounts"

  # The app checks GitHub Releases itself and can install updates in place.
  auto_updates true
  livecheck do
    url "https://github.com/himkit/claude-accounts/releases/latest"
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Claude Accounts.app"
  binary "#{appdir}/Claude Accounts.app/Contents/Resources/claude-switch"

  # The app is not notarized. Homebrew puts the quarantine flag on it, so macOS refuses to open
  # it and kills the bundled claude-switch script. Homebrew 5 removed `--no-quarantine` from its
  # commands, so the cask removes the flag itself after every install and upgrade.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Claude Accounts.app"],
                   sudo: false
  end

  # Saved logins and settings. Session backups in ~/Backups/claude-sessions are never touched.
  zap trash: [
    "~/Library/LaunchAgents/local.claude-accounts.plist",
    "~/Library/Preferences/local.claude-accounts.plist",
    "~/Library/Application Support/Claude Account Switcher",
  ]
end
