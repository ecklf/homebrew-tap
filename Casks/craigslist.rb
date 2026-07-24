cask "craigslist" do
  version "1.0.1"
  sha256 "299f9b73783d43deec0ce8d237f69857eeda6de8738e5a99a359713a1ce060c3"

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
