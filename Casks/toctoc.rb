cask "toctoc" do
  version "0.3.0"
  sha256 "7044ca62644d15e843c3c3091030f161c65437f0179686a688c6e8594e449426"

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
    "~/Library/Application Support/dev.sebastiano.toctoc",
    "~/Library/Caches/dev.sebastiano.toctoc",
    "~/Library/HTTPStorages/dev.sebastiano.toctoc",
    "~/Library/HTTPStorages/dev.sebastiano.toctoc.binarycookies",
    "~/Library/Preferences/dev.sebastiano.toctoc.plist",
  ]
end
