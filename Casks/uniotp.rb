cask "uniotp" do
  version "1.0.0"
  sha256 "cc43b47b490f46d75faf6d0a54265c627d9099fd33d9b3ac4c9cd3a6eb5c877c"

  url "https://github.com/aodjo/UniOTP/releases/download/v#{version}/UniOTP-macOS.zip"
  name "UniOTP"
  desc "Two-factor authenticator with encrypted sync and menu bar access"
  homepage "https://github.com/aodjo/UniOTP"

  livecheck do
    url "https://api.github.com/repos/aodjo/UniOTP/releases"
    strategy :json do |json|
      json.filter_map do |release|
        next if release["draft"] || release["prerelease"]
        next unless release["assets"].any? { |asset| asset["name"] == "UniOTP-macOS.zip" }

        release["tag_name"][/\Av(\d+\.\d+\.\d+)\z/, 1]
      end
    end
  end

  depends_on macos: :tahoe

  app "UniOTP.app"

  uninstall quit: "dev.junx.UniOTP"

  caveats <<~EOS
    UniOTP requires macOS 26.5 or later.
  EOS
end
