cask "lokii" do
  version "0.2.1"

  if Hardware::CPU.intel?
    sha256 "75e4bee8261176a63e98f44ada0c8f67f33afca3af4fa06cb78b72624edef030"
    url "https://github.com/huangy7/lokii/releases/download/v#{version}/Lokii-x86_64.dmg"
  else
    sha256 "cbd1a94389ded32410d95f7e6344a346ba0621aca16ff6ec44c7a2f898276933"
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
