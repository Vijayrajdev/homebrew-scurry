cask "scurry" do
  version "2.5.0"
  sha256 "966f3730f08933ffee4b08a2d4370298661bb8be9dd90294015b95f289d2c406"

  url "https://github.com/Vijayrajdev/Scurry/releases/download/v#{version}/Scurry.zip",
      verified: "github.com/Vijayrajdev/Scurry/"
  name "Scurry"
  desc "Smooth scrolling, gestures and window snapping for any mouse"
  homepage "https://vijayrajdev.github.io/Scurry/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Scurry.app"

  uninstall quit:       "com.vijayrajdev.scurry",
            login_item: "Scurry"

  zap trash: [
    "~/Library/Application Support/Scurry",
    "~/Library/Preferences/com.vijayrajdev.scurry.plist",
  ]

  caveats <<~EOS
    Apple hasn't checked Scurry, so macOS warns you the first time you open each version.
    Click Done, then go to System Settings > Privacy & Security and click Open Anyway.
  EOS
end
