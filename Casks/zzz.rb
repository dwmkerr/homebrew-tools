# Cask for dwmkerr/homebrew-tools (Casks/zzz.rb), rendered by the release workflow with
# envsubst. VERSION, TAG and SHA_APP come from the release's notarised Zzz.zip.
cask "zzz" do
  version "0.1.0"
  sha256 "1b2127fa25cd64c602e2997522670f72b7bca97a45f261313f07ed52e6363850"

  url "https://github.com/dwmkerr/zzz/releases/download/zzz-v0.1.0/Zzz.zip"
  name "Zzz"
  desc "Menu bar app that shows when your Mac will sleep and warns when it won't"
  homepage "https://github.com/dwmkerr/zzz"

  depends_on macos: ">= :ventura"

  app "Zzz.app"

  # Zzz is a menu bar app with no Dock icon, so open it or the install looks like it did nothing.
  postflight do
    system_command "/usr/bin/open", args: ["-a", "#{appdir}/Zzz.app"]
  end

  # The helper and login item are left registered on uninstall, because brew upgrade
  # uninstalls too and would make you approve the helper again after every update.
  uninstall quit: "com.dwmkerr.zzz"

  zap trash: [
    "~/Library/Logs/Zzz",
    "~/Library/Preferences/com.dwmkerr.zzz.plist",
  ]

  caveats <<~EOS
    Zzz is in the menu bar and starts at login. The first time you turn on
    Stay Awake When Lid Closed, allow Zzz in Login Items & Extensions so it
    can change lid-closed sleep without a password.
  EOS
end
