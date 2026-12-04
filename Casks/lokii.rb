cask "lokii" do
  version "0.2.2"

  if Hardware::CPU.intel?
    sha256 "9a7a6da308d7eac8163752a459a8af255730ab58d467a3c76714024e56f83f3d"
    url "https://github.com/huangy7/lokii/releases/download/v#{version}/Lokii-x86_64.dmg"
  else
    sha256 "daf7a0e845bf08c4ef66b6a027a03c4681e4e0b08026ddaff503ed9a0261cdfd"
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
