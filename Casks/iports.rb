cask "iports" do
  version "0.9.0"
  sha256 "52aa891ce660b4e464a4cb8eadc27d64b5524da29f62ba5e8a2239dfb71801e0"

  url "https://github.com/mac-fantasy/iPorts/releases/download/v#{version}/iPorts-#{version}-macos-universal.zip"
  name "iPorts"
  desc "Menu bar port and external device monitor"
  homepage "https://github.com/mac-fantasy/iPorts"

  auto_updates true
  depends_on macos: :sonoma

  app "iPorts.app"

  uninstall quit: "local.iports.app"

  zap trash: [
    "~/Library/Caches/local.iports.app",
    "~/Library/Preferences/local.iports.app.plist",
  ]
end
