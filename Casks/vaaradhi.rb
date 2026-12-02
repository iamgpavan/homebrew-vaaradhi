cask "vaaradhi" do
  version "0.1.0-beta.6"
  sha256 "484fae5d92f4dc89ee2dc3945b1d21a4dd718d4838d5ba0f103ca67f5f3ec802"

  url "https://github.com/iamgpavan/vaaradhi-releases/releases/download/v0.1.0-beta.6/Vaaradhi_0.1.0-beta.6_universal.dmg"
  name "Vaaradhi"
  desc "Database client for Postgres, MySQL, MongoDB and Redis"
  homepage "https://github.com/iamgpavan/vaaradhi-releases"

  depends_on macos: :monterey

  app "Vaaradhi.app"

  # Not notarised yet: without this, Gatekeeper blocks the first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Vaaradhi.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.vaaradhi.app",
    "~/Library/Caches/com.vaaradhi.app",
    "~/Library/Saved Application State/com.vaaradhi.app.savedState",
    "~/Library/WebKit/com.vaaradhi.app",
  ]
end
