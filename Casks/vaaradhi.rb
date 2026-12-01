cask "vaaradhi" do
  version "0.1.0-beta.3"
  sha256 "e2e0a237d4a9947ea44fe7311d5e921f0352665becf58bfbf039860dc5b1bf1e"

  url "https://github.com/iamgpavan/vaaradhi-releases/releases/download/v0.1.0-beta.3/Vaaradhi_0.1.0-beta.3_universal.dmg"
  name "Vaaradhi"
  desc "Database client for Postgres, MySQL, MongoDB and Redis"
  homepage "https://github.com/iamgpavan/vaaradhi-releases"

  depends_on macos: ">= :monterey"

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
