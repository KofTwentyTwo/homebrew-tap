cask "perfectcup" do
  version "0.4.1"
  sha256 "62d5effce79aea54a02fc8a243c060fb8462e59f370371ef729ae2852784f773"

  url "https://git.kof22.com/KofTwentyTwo/PerfectCup/releases/download/v#{version}/PerfectCup-#{version}-macos-arm64.dmg"
  name "PerfectCup"
  desc "Monitor, control, and inspect your Ember Bluetooth LE smart mug"
  homepage "https://git.kof22.com/KofTwentyTwo/PerfectCup"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "PerfectCup.app"

  uninstall quit: "com.kof22.PerfectCup"

  zap trash: [
    "~/Library/Application Support/PerfectCup",
    "~/Library/Caches/com.kof22.PerfectCup",
    "~/Library/Preferences/com.kof22.PerfectCup.plist",
    "~/Library/Saved Application State/com.kof22.PerfectCup.savedState",
  ]
end
