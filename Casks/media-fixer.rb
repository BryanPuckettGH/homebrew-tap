cask "media-fixer" do
  arch arm: "arm64", intel: "x86_64"

  version "2.2.0"
  sha256 arm:   "f4688016b051776435d97de152b749d05c62c87f229ceb78dc5e063779be4410",
         intel: "663d8c784fd58e69e84a7486dccfc9f2b20e83569eeae8d5a677eb36ae592934"

  url "https://github.com/BryanPuckettGH/media-fixer/releases/download/v#{version}/Media-Fixer-#{arch}.dmg"
  name "Media Fixer"
  desc "Tidies messy movie and TV folders for Plex, Jellyfin, Emby, Kodi and Infuse"
  homepage "https://github.com/BryanPuckettGH/media-fixer"

  depends_on macos: ">= :sonoma"

  app "Media Fixer.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Media Fixer.app"], sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Media Fixer",
    "~/Library/Preferences/com.southfloridamedia.mediafixer.plist",
  ]
end
