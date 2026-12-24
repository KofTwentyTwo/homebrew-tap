cask "perfectcup" do
  version "1.0.0"
  sha256 "1732cde37419d262b1ae3d57647a5a96a7c12ae00b4337de493ea20ba778916a"

  url "https://git.kof22.com/KofTwentyTwo/PerfectCup/releases/download/v#{version}/PerfectCup-#{version}-macos-arm64.dmg"
  name "PerfectCup"
  desc "Monitor, control, and inspect your Ember Bluetooth LE smart mug"
  homepage "https://git.kof22.com/KofTwentyTwo/PerfectCup"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "PerfectCup.app"
  binary "#{appdir}/PerfectCup.app/Contents/Helpers/perfectcup"

  uninstall quit: "com.kof22.PerfectCup"

  zap trash: [
    "~/Library/Application Support/PerfectCup",
    "~/Library/Caches/com.kof22.PerfectCup",
    "~/Library/Containers/com.kof22.PerfectCup",
    "~/Library/Preferences/com.kof22.PerfectCup.plist",
    "~/Library/Saved Application State/com.kof22.PerfectCup.savedState",
  ]
end
