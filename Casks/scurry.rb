cask "scurry" do
  version "2.5.1"
  sha256 "298f2b56a783caf25d2c8cc8cf690c8f8933647ab90c4baebf9fb8fae255d6a2"

  url "https://github.com/Vijayrajdev/Scurry/releases/download/v#{version}/Scurry.zip"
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
