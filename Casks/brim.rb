cask "brim" do
  version "0.10.0"
  sha256 "7d93c5ef800cd9e99b395a8d01f560e9ed6040dacc4bce018469f9ff229cbd61"

  url "https://github.com/nodediggity/brim/releases/download/v#{version}/Brim-#{version}.dmg"
  name "Brim"
  desc "Menu bar meter for the on-device model's context window in the iOS Simulator"
  homepage "https://github.com/nodediggity/brim"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :golden_gate

  app "Brim.app"

  zap trash: [
    "~/Library/Containers/bar.brim.app",
    "~/Library/Containers/sh.brim.app",
  ]
end
