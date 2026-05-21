cask "craigslist" do
  version "1.0.0"
  sha256 "22e031b71ffb103b43b6c8210c2e499a5517a38061b926c4be22b8d2f9048fc2"

  url "https://github.com/ecklf/homebrew-tap/releases/download/craigslist-v#{version}/craigslist-#{version}-macos.zip"
  name "Craigslist"
  desc "Quick access to your GitHub pull requests"
  homepage "https://github.com/ecklf/craigslist"

  app "Craigslist.app"

  zap trash: [
    "~/Library/Application Support/Craigslist",
    "~/Library/Caches/Craigslist",
    "~/Library/Preferences/com.craigslist.plist",
  ]
end
