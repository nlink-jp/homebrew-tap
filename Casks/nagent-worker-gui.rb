cask "nagent-worker-gui" do
  version "0.1.0"
  sha256 "1e1e3748219925229be3e1c33d263d0a19fbeb53d5bd440abd09a95855ffd332"

  url "https://github.com/nlink-jp/nagent-worker-gui/releases/download/v#{version}/nagent-worker-gui-v#{version}-darwin-arm64.zip"
  name "nagent-worker-gui"
  desc "Menu-bar view of the autonomous worker of nagent"
  homepage "https://github.com/nlink-jp/nagent-worker-gui"

  # Developer ID signed + Apple-notarized + stapled .app (Apple Silicon only).
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "NagentWorker.app"

  zap trash: [
    "~/Library/Caches/jp.nlink.nagent-worker-gui",
    "~/Library/Preferences/jp.nlink.nagent-worker-gui.plist",
    "~/Library/Saved Application State/jp.nlink.nagent-worker-gui.savedState",
    "~/Library/WebKit/jp.nlink.nagent-worker-gui",
  ]
end
