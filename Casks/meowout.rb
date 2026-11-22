cask "meowout" do
  version "1.10.0"
  
  if Hardware::CPU.intel?
    sha256 "62f2ed53437da4191fc3784cb64f06cb32fa8efb1fb468321b8ff32cf05b7b7d"
    url "https://github.com/huangy7/MeowOut/releases/download/v#{version}/MeowOut-x86_64.dmg"
  else
    sha256 "7903c6236a96d271a8bce920c9108fe5bcc49a04a3ed1d15a805a9c933595241"
    url "https://github.com/huangy7/MeowOut/releases/download/v#{version}/MeowOut-arm64.dmg"
  end

  name "MeowOut"
  desc "A lovely macOS assistant"
  homepage "https://github.com/huangy7/MeowOut"

  app "MeowOut.app"
  
  zap trash: [
    "~/Library/Application Scripts/com.huangy7.MeowOut",
    "~/Library/Containers/com.huangy7.MeowOut"
  ]
end
