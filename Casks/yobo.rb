cask "yobo" do
  version "1.0.0"
  sha256 "298f9532578828b8d67874b9c256aa6b44671f60bd1b88db483f188eac7b5bd6"

  url "https://github.com/aodjo/Yobo/releases/download/v#{version}/Yobo-#{version}-universal.zip"
  name "Yobo"
  desc "Notch utilities for files, notes, music, focus timers and AI"
  homepage "https://github.com/aodjo/Yobo"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Yobo.app"

  uninstall quit: "dev.aodjo.Yobo"
end
