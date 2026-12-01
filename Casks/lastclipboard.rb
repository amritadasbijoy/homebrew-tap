cask "lastclipboard" do
  version "1.1.0"
  sha256 "a36a2ac1e040fb82e5762ae162408637bd8ee0c2fac499ac47334763f3fe5578"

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
