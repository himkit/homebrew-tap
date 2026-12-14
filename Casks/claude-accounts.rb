cask "claude-accounts" do
  version "1.3.2"
  sha256 "67aa1df71de24ace3655826c8c1c721a4be7ee7e5bd83271a9e5c358071eefe9"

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

  depends_on macos: ">= :sonoma"

  app "Claude Accounts.app"
  binary "#{appdir}/Claude Accounts.app/Contents/Resources/claude-switch"

  # Saved logins and settings. Session backups in ~/Backups/claude-sessions are never touched.
  zap trash: [
    "~/Library/LaunchAgents/local.claude-accounts.plist",
    "~/Library/Preferences/local.claude-accounts.plist",
    "~/Library/Application Support/Claude Account Switcher",
  ]
end
