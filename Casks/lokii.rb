cask "lokii" do
  version "0.2.3"

  if Hardware::CPU.intel?
    sha256 "85b327b6a55d3a84a9e8725b9318ca505d0a4223871746bcd8804f3a550f7cd0"
    url "https://github.com/huangy7/lokii/releases/download/v#{version}/Lokii-x86_64.dmg"
  else
    sha256 "fc4cfbd41a3034df14416702233006620cbeb483529d08794ab63e0ffbf73e1e"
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
