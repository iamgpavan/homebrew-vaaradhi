cask "vaaradhi" do
  version "0.1.0-beta.4"
  sha256 "52588e469f579f95e2c6480eff51bc1a7ded52ea8e5d6c5fd5334b4b2fb22931"

  url "https://github.com/iamgpavan/vaaradhi-releases/releases/download/v0.1.0-beta.4/Vaaradhi_0.1.0-beta.4_universal.dmg"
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
