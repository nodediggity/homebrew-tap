cask "brim" do
  version "0.9.0"
  sha256 "63da39dae619105223c153f8b8d170cd626be87e04a2fe81a6e9477cc46c73b2"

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

  zap trash: "~/Library/Containers/sh.brim.app"
end
