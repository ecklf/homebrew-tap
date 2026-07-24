cask "reclaim-command" do
  version "1.0.0"
  sha256 "81ec23d0d19f9d789414f25090f287ce97e88973a6ac846eaa89a4bcb8578bc6"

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
