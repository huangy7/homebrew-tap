cask "lokii" do
  version "0.2.5"

  if Hardware::CPU.intel?
    sha256 "4ccc7c8d228395b5ba02ca901b72ed78396c10ce849ad4e795c141ac61713941"
    url "https://github.com/huangy7/lokii/releases/download/v#{version}/Lokii-x86_64.dmg"
  else
    sha256 "1921a82880cfd4332d19683b3fcc5e1960e7b84b51892771634620be58146a5d"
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
