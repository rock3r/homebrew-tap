cask "headroom-quotas" do
  version "1.7.0"
  sha256 "7622658d778552f83c0b2e050c07ed1f447740777dee7cc57181ebe37b3d8d95"

  url "https://github.com/rock3r/headroom/releases/download/v#{version}/headroom-mac-#{version}.zip"
  name "Headroom"
  desc "Menu bar app that shows what is left of your AI subscription quotas"
  homepage "https://github.com/rock3r/headroom"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  # Another app also installs as Headroom.app.
  conflicts_with cask: "headroom"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Headroom.app"

  uninstall quit: "dev.sebastiano.headroom.mac"

  zap trash: [
    "~/Library/Application Scripts/dev.sebastiano.headroom.mac",
    "~/Library/Containers/dev.sebastiano.headroom.mac",
  ]
end
