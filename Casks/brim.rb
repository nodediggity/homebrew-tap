cask "brim" do
  version "0.9.1"
  sha256 "8f26d4adcf9ae763f090deca26005cdb77525419f37c8cd1a9d2b8dd9931fafd"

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
