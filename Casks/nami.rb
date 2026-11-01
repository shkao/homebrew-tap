cask "nami" do
  version "1.1.2"
  sha256 "3af1e5f88eda9c6c537470f6388bc111159e2846ef6ef189a34ecf49c16539bd"

  url "https://github.com/shkao/Nami/releases/download/v#{version}/Nami.zip"
  name "Nami"
  desc "Lightweight macOS menu bar app for streaming Japanese regional FM radio"
  homepage "https://github.com/shkao/Nami"

  depends_on macos: :sonoma

  app "Nami.app"

  zap trash: [
    "~/Library/Preferences/com.nami.app.plist",
  ]
end
