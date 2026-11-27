cask "pressto" do
  version "1.4"
  sha256 "d56975721274ae3f14c1443c84e64a260ac6e64d83788f5b8ad2238589ce78ff"

  url "https://github.com/nillebco/pressto/releases/download/v#{version}/Pressto-#{version}.zip"
  name "Pressto"
  desc "Keyboard palette over the accessibility tree"
  homepage "https://pressto.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Pressto.app"

  uninstall quit: "co.nillebco.pressto"

  zap trash: [
    "~/Library/Application Support/Pressto",
    "~/Library/Caches/co.nillebco.pressto",
    "~/Library/Preferences/co.nillebco.pressto.plist",
  ]
end
