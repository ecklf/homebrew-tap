cask "craigslist" do
  version "1.0.3"
  sha256 "d50120e222a067c7b66f18530cf60d05a2a8d30eb19c07cd9b682731d14a2a28"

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
