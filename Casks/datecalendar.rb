cask "datecalendar" do
  version "1.0.1"
  sha256 "70d1c22872346f2a3e377e2db24c439bd353d0ca36f3ee0dc95202dcf00e930e"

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
