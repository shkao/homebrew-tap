cask "nami" do
  version "1.1.3"
  sha256 "948ce2aa3b33355cd9a80ad618c44892e7ed4b9b506a4465c77964a075420778"

  url "https://github.com/shkao/Nami/releases/download/v#{version}/Nami.zip"
  name "Nami"
  desc "Menu bar app for streaming Japanese community FM radio"
  homepage "https://github.com/shkao/Nami"

  depends_on macos: :sonoma

  app "Nami.app"

  zap trash: [
    "~/Library/Caches/com.nami.app",
    "~/Library/HTTPStorages/com.nami.app",
    "~/Library/HTTPStorages/com.nami.app.binarycookies",
    "~/Library/Preferences/com.nami.app.plist",
  ]
end
