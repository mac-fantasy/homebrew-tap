cask "iports" do
  version "0.10.0"
  sha256 "73c754ffe1366389a982ae7cff46137009a4e558f8241840481e71d62d3bbe8a"

  url "https://github.com/mac-fantasy/iPorts/releases/download/v#{version}/iPorts-#{version}-macos-universal.zip"
  name "iPorts"
  desc "Menu bar port and external device monitor"
  homepage "https://github.com/mac-fantasy/iPorts"

  auto_updates true
  depends_on macos: :sonoma

  app "iPorts.app"

  uninstall launchctl: "local.iports.power-helper",
            quit:      "local.iports.app"

  zap trash: [
    "~/Library/Caches/local.iports.app",
    "~/Library/Preferences/local.iports.app.plist",
  ]
end
