cask "craigslist" do
  version "1.0.1"
  sha256 "d776f13386a481c9650c9d5679593a31878dd06e12ec8fd5528a2c82df839169"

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
