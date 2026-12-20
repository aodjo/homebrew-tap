cask "datecalendar" do
  version "1.0.0"
  sha256 "22330f34983cfca7463c955210b6b29e7d99593386e8e347e29cf6bfed6cbbfe"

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
