cask "recommand" do
  version "11.0.0"
  sha256 "8ce3b50feee952c831033b212248a57eec4fec925638f390c3a6ca18f4c262b2"

  url "https://github.com/ecklf/homebrew-tap/releases/download/recommand-v#{version}/recommand-#{version}-macos.zip"
  name "Recommand"
  desc "Quick app switching with Right Command"
  homepage "https://github.com/ecklf/recommand"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Recommand.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-rc", "#{appdir}/Recommand.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Recommand",
    "~/Library/Caches/Recommand",
    "~/Library/Preferences/app.glaze.macos.o9zeeoqk-local.plist",
  ]
end
