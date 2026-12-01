cask "lastclipboard" do
  version "1.1.3"
  sha256 "3c5dcfa41f63653fe891b0e2f6282a0560bc93d3a5a982fd19affe622d12c710"

  url "https://github.com/lastclipboard/lastclipboard/releases/download/v#{version}/LastClipboard.dmg"
  name "LastClipboard"
  desc "Clipboard history in the menu bar"
  homepage "https://lastclipboard.github.io/lastclipboard/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "LastClipboard.app"

  zap trash: [
    "~/Library/Application Support/LastClipboard",
    "~/Library/Preferences/io.github.lastclipboard.LastClipboard.plist",
  ]

  caveats <<~EOS
    LastClipboard is not notarized by Apple, so macOS blocks it the first time.
    Open System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
