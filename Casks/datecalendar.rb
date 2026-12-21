cask "datecalendar" do
  version "1.0.2"
  sha256 "5bb5c66318fe492b34bda1a93e890bbaa76afe16bcda5efdab04762bfa7d302d"

  url "https://github.com/aodjo/dateCalendar/releases/download/v#{version}/DateCalendar-macOS.zip"
  name "DateCalendar"
  desc "Korean monthly calendar above notifications in Notification Center"
  homepage "https://github.com/aodjo/dateCalendar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "DateCalendar.app"

  uninstall quit: "local.datecalendar.app"

  caveats <<~EOS
    Grant DateCalendar Accessibility access in System Settings to position the calendar above notifications.
  EOS
end
