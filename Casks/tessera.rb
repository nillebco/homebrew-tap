cask "tessera" do
  version "0.2.0"
  sha256 "d2ac4a8a48e36f3eba9c1665b262b17e1b70a5d2700760e0a54ab59b11677613"

  url "https://github.com/nillebco/tessera/releases/download/v#{version}/Tessera-#{version}.zip"
  name "Tessera"
  desc "Window manager built around real Mission Control Spaces"
  homepage "https://github.com/nillebco/tessera"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Tessera.app"
  binary "#{appdir}/Tessera.app/Contents/MacOS/tessera"

  uninstall quit: "co.nillebco.tessera"

  zap trash: [
    "~/.config/tessera",
    "~/Library/Logs/tessera.log",
    "~/Library/Preferences/co.nillebco.tessera.plist",
  ]
end
