cask "uniotp" do
  version "1.0.2"
  sha256 "0a8286756dd6ce1ecf829a36a4a1a94a7b882d2a2b0b8cd382cb27f69a67840e"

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
