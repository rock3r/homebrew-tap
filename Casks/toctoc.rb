cask "toctoc" do
  version "0.2.0"
  sha256 "c0fba74e2f26e0b7cb00271103036c51e71d9e1c59e7837a597e9c7461cfb6a0"

  url "https://github.com/rock3r/toctoc/releases/download/v#{version}/TocToc-#{version}.zip"
  name "TocToc"
  desc "Menu bar app that shows when 1Password waits for an SSH approval"
  homepage "https://github.com/rock3r/toctoc"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "TocToc.app"

  uninstall quit: "dev.sebastiano.toctoc"

  zap trash: [
    "~/Library/Caches/dev.sebastiano.toctoc",
    "~/Library/HTTPStorages/dev.sebastiano.toctoc",
    "~/Library/Preferences/dev.sebastiano.toctoc.plist",
  ]
end
