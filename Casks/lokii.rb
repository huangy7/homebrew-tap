cask "lokii" do
  version "0.2.4"

  if Hardware::CPU.intel?
    sha256 "59d424a2be7e8ec3d2046fdba5f3b907d2f700d122e54c39be0397808e88b3c7"
    url "https://github.com/huangy7/lokii/releases/download/v#{version}/Lokii-x86_64.dmg"
  else
    sha256 "50f8f67cad97ea0da3783378a35298fff25744e130e2a914e8c648787e7d7804"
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
