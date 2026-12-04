cask "vaaradhi" do
  version "0.1.0-beta.7"
  sha256 "7af2587444acd3aa630ba0f979e28945732e1418d9954742e9d56d408d30505a"

  url "https://github.com/iamgpavan/vaaradhi-releases/releases/download/v0.1.0-beta.7/Vaaradhi_0.1.0-beta.7_universal.dmg"
  name "Vaaradhi"
  desc "Database client for Postgres, MySQL, MongoDB and Redis"
  homepage "https://github.com/iamgpavan/vaaradhi-releases"

  depends_on macos: :monterey

  app "Vaaradhi.app"
  # ,  in the terminal.
  binary "#{appdir}/Vaaradhi.app/Contents/MacOS/vaaradhi"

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
