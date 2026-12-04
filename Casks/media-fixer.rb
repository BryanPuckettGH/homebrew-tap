cask "media-fixer" do
  arch arm: "arm64", intel: "x86_64"

  version "2.1.0"
  sha256 arm:   "1acac2459fa0cb2ebff77e5e254285b7b965cab4a21d5e2e38b5fee163c71c95",
         intel: "ecfc2e9e44b8dc9447d0e33cf35b0018044641313561ca4719e5fd30e6b66d2e"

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
