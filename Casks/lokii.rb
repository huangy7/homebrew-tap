cask "lokii" do
  version "0.2.6"

  if Hardware::CPU.intel?
    sha256 "66f9105eaf1e68734018191aa97dc1dcbe1d36c7696af6a5784553f35331d333"
    url "https://github.com/huangy7/lokii/releases/download/v#{version}/Lokii-x86_64.dmg"
  else
    sha256 "eb04b1b8dded0fbb86013341d2a67495177bbfde9c8ab76e04895b230431437a"
    url "https://github.com/huangy7/lokii/releases/download/v#{version}/Lokii-arm64.dmg"
  end

  name "Lokii"
  desc "Ultra-fast, lightweight native macOS instant file search tool"
  homepage "https://lokii.huangy.top"

  app "Lokii.app"

  zap trash: [
    "~/Library/Application Support/com.lokii.app",
    "~/Library/Caches/com.lokii.app",
    "~/Library/Preferences/com.lokii.app.plist",
  ]
end
