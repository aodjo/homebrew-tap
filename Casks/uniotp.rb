cask "uniotp" do
  version "1.0.1"
  sha256 "e7ccf1e055461b45d5015f9ca2bcf76ef3cd279a48ee98e37324a5229ae48d7f"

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
