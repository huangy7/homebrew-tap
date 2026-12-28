cask "lokii" do
  version "0.2.7"

  if Hardware::CPU.intel?
    sha256 "072a192fee9b8799d86b91e1318d3794b5fbf9e51afc76b234f2a47d54762dce"
    url "https://github.com/huangy7/lokii/releases/download/v#{version}/Lokii-x86_64.dmg"
  else
    sha256 "b184c84e769b3a02f85f2c7f2d89586b4e11bc10c0b4b7efbe4b49b831fabb87"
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
