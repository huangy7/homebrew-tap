cask "lokii" do
  version "0.2.0"

  if Hardware::CPU.intel?
    sha256 "407949935e783e7599692852c52b6e404d8e2edff97bf5bc08faf080fb169b43"
    url "https://github.com/huangy7/lokii/releases/download/v#{version}/Lokii-x86_64.dmg"
  else
    sha256 "c33afa9464990de9c4a7a492344a27556c32d1ab17e099074d2290c36bab94f3"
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
