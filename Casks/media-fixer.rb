cask "media-fixer" do
  arch arm: "arm64", intel: "x86_64"

  version "2.1.1"
  sha256 arm:   "ae02cbfe1b613b8c7624522f0b88aee59d2a828fdc17c5e31b357cdad87d2ad0",
         intel: "8c88e765b96d15626a24dd9d0e29efbbf14449e00d234ffc0e7dd04341048ae1"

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
