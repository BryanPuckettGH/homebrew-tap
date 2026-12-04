cask "media-fixer" do
  arch arm: "arm64", intel: "x86_64"

  version "2.2.1"
  sha256 arm:   "e765e0453e2921886f0c6a10387255bd5cf47afd6c39ce4e50cb4a96f4956602",
         intel: "870a48465835039a36b403cd0b997966f600dd9dba2bd3b392507aefea34c6e0"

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
