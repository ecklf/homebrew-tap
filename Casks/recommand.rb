cask "recommand" do
  version "12.0.0"
  sha256 "62282545fe8adb13b8a5502004367ba9d93f25d2fad20bec71f614de8be7b723"

  url "https://github.com/ecklf/homebrew-tap/releases/download/recommand-v#{version}/recommand-#{version}-macos.zip"
  name "Recommand"
  desc "Quick app switching with Right Command"
  homepage "https://github.com/ecklf/recommand"

  depends_on macos: :sonoma

  app "Recommand.app"

  zap trash: [
    "~/Library/Application Support/com.ecklf.Recommand",
    "~/Library/Caches/com.ecklf.Recommand",
    "~/Library/Preferences/com.ecklf.Recommand.plist",
    "~/Library/Saved Application State/com.ecklf.Recommand.savedState",
  ]
end
