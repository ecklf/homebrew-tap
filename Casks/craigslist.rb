cask "craigslist" do
  version "1.0.2"
  sha256 "44d69a2b7d487473a5a8480643ffe4b35170e9f80c26e13abc2cb22155281698"

  url "https://github.com/ecklf/homebrew-tap/releases/download/craigslist-v#{version}/craigslist-#{version}-macos.zip"
  name "Craigslist"
  desc "Quick access to your GitHub pull requests"
  homepage "https://github.com/ecklf/craigslist"

  app "Craigslist.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-rc", "#{appdir}/Craigslist.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Craigslist",
    "~/Library/Caches/Craigslist",
    "~/Library/Preferences/com.craigslist.plist",
  ]
end
