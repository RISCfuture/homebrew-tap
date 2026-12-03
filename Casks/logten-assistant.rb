cask "logten-assistant" do
  version "1.0"
  sha256 "03341a7340d51b7e79deeea2016844280ca71d7b20cb16660414265b43c12f9e"

  url "https://github.com/RISCfuture/LogTen-Assistant/releases/download/#{version}/LogTen-Assistant-#{version}.dmg"
  name "LogTen Assistant"
  desc "Audits a LogTen logbook and checks it against part 61 currency rules"
  homepage "https://riscfuture.github.io/LogTen-Assistant/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :golden_gate

  app "LogTen Assistant.app"

  zap trash: [
    "~/Library/Application Scripts/codes.tim.LogTenAssistant",
    "~/Library/Containers/codes.tim.LogTenAssistant",
  ]
end
