cask "recommand" do
  version "11.0.1"
  sha256 "40a05a741524b54a373d89f00aed79d95f38d5e700136ce73b2142fec28645a2"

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
