cask "reclaim-command" do
  version "11.0.0"
  sha256 "760c5511961e0a1accdc60ce4b07ee730496f8b7fd16b934316abe6b75f2e4a6"

  url "https://github.com/ecklf/homebrew-tap/releases/download/reclaim-command-v#{version}/reclaim-command-#{version}-macos.zip"
  name "Reclaim Command"
  desc "Quick app switching with Right Command"
  homepage "https://github.com/ecklf/reclaim-command"

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Reclaim Command.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-rc", "#{appdir}/Reclaim Command.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Reclaim Command",
    "~/Library/Caches/Reclaim Command",
    "~/Library/Preferences/app.glaze.macos.o9zeeoqk-local.plist",
  ]
end
